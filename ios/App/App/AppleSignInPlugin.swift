import Foundation
import UIKit
import AuthenticationServices
import Capacitor

/**
 * iOS 1.0: «كمّل بآبل» (Sign in with Apple, App Store guideline 4.8), a local plugin registered by MainViewController.
 *
 * The web calls window.Capacitor.Plugins.AppleSignIn.authorize() inside a tap. It resolves
 *   { identityToken, user, email, givenName, familyName, authorizationCode }
 * (identityToken = the JWT as text; email / names come only on the FIRST sign-in of this Apple ID with this app, otherwise null;
 * authorizationCode is extra, for revoking the Apple token when the account is deleted).
 * It rejects with code "cancel" when the player closes Apple's sheet, and code "error" for anything else.
 * Nothing here runs at app start: only when the web calls authorize().
 */
@objc(AppleSignInPlugin)
public class AppleSignInPlugin: CAPPlugin, CAPBridgedPlugin, ASAuthorizationControllerDelegate, ASAuthorizationControllerPresentationContextProviding {
    public let identifier = "AppleSignInPlugin"
    public let jsName = "AppleSignIn"
    public let pluginMethods: [CAPPluginMethod] = [
        CAPPluginMethod(name: "authorize", returnType: CAPPluginReturnPromise)
    ]

    /** the call waiting for Apple's answer (one at a time) */
    private var pendingCall: CAPPluginCall?
    /** kept alive until Apple answers */
    private var authController: ASAuthorizationController?

    @objc func authorize(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            if let previous = self.pendingCall {
                // a second tap while the sheet is open: the older call ends, the new one waits
                previous.reject("Another Apple sign-in started", "error")
            }
            self.pendingCall = call

            let request = ASAuthorizationAppleIDProvider().createRequest()
            request.requestedScopes = [.fullName, .email]

            let controller = ASAuthorizationController(authorizationRequests: [request])
            controller.delegate = self
            controller.presentationContextProvider = self
            self.authController = controller
            controller.performRequests()
        }
    }

    // MARK: - ASAuthorizationControllerPresentationContextProviding

    public func presentationAnchor(for controller: ASAuthorizationController) -> ASPresentationAnchor {
        if let window = self.bridge?.viewController?.view.window {
            return window
        }
        let scenes = UIApplication.shared.connectedScenes.compactMap { $0 as? UIWindowScene }
        for scene in scenes {
            if let window = scene.windows.first(where: { $0.isKeyWindow }) ?? scene.windows.first {
                return window
            }
        }
        return ASPresentationAnchor()
    }

    // MARK: - ASAuthorizationControllerDelegate

    public func authorizationController(controller: ASAuthorizationController, didCompleteWithAuthorization authorization: ASAuthorization) {
        guard let call = takePendingCall() else { return }

        guard let credential = authorization.credential as? ASAuthorizationAppleIDCredential else {
            call.reject("Unexpected Apple credential", "error")
            return
        }
        guard let tokenData = credential.identityToken,
              let identityToken = String(data: tokenData, encoding: .utf8) else {
            call.reject("Apple did not return an identity token", "error")
            return
        }

        var authorizationCode: String?
        if let codeData = credential.authorizationCode {
            authorizationCode = String(data: codeData, encoding: .utf8)
        }

        let result: [String: Any] = [
            "identityToken": identityToken,
            "user": credential.user,
            "email": orNull(credential.email),
            "givenName": orNull(credential.fullName?.givenName),
            "familyName": orNull(credential.fullName?.familyName),
            "authorizationCode": orNull(authorizationCode)
        ]
        call.resolve(result)
    }

    public func authorizationController(controller: ASAuthorizationController, didCompleteWithError error: Error) {
        guard let call = takePendingCall() else { return }

        if let authError = error as? ASAuthorizationError, authError.code == .canceled {
            call.reject("Apple sign-in cancelled", "cancel", error)
            return
        }
        call.reject(error.localizedDescription, "error", error)
    }

    // MARK: - helpers

    private func takePendingCall() -> CAPPluginCall? {
        let call = pendingCall
        pendingCall = nil
        authController = nil
        return call
    }

    private func orNull(_ value: String?) -> Any {
        if let value = value, !value.isEmpty {
            return value
        }
        return NSNull()
    }
}
