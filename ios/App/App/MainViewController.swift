import UIKit
import Capacitor

/**
 * iOS 1.0: the app's web view screen (Capacitor's bridge screen + the app's own pieces).
 * - registers the local AppleSignIn plugin (AppleSignInPlugin.swift);
 * - opens a shared https://sahrah.geddo.online/... link (Universal Link, owner rule 30 Nov «every link opens the app») inside
 *   the web view, like Android's App Links. SceneDelegate hands the link over.
 */
class MainViewController: CAPBridgeViewController {
    static let siteHost = "sahrah.geddo.online"

    /** a link that arrived before the web view existed (cold start): opened right after the first load starts */
    private var pendingLink: URL?

    override open func capacitorDidLoad() {
        bridge?.registerPluginInstance(AppleSignInPlugin())
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        if let link = pendingLink {
            pendingLink = nil
            webView?.load(URLRequest(url: link))
        }
    }

    /** true when the link is one of our https pages (anything else is ignored) */
    static func isSiteLink(_ url: URL) -> Bool {
        return url.scheme?.lowercased() == "https" && url.host?.lowercased() == siteHost
    }

    /** open one of our https pages in the web view (now, or once the web view is ready) */
    func openSiteLink(_ url: URL) {
        guard MainViewController.isSiteLink(url) else { return }
        if isViewLoaded, let webView = webView {
            webView.load(URLRequest(url: url))
        } else {
            pendingLink = url
        }
    }
}
