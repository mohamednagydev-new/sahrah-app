import UIKit
import Capacitor

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = scene as? UIWindowScene else { return }

        window = UIWindow(windowScene: windowScene)
        // iOS 1.0: the app's own bridge screen (registers AppleSignIn, opens our shared links in the web view)
        let main = MainViewController()
        window?.rootViewController = main
        window?.makeKeyAndVisible()

        SceneDelegateProxy.shared.scene(scene, willConnectTo: session, options: connectionOptions)

        // iOS 1.0: the app was started by tapping a shared https://sahrah.geddo.online/... link (Universal Link)
        for activity in connectionOptions.userActivities where activity.activityType == NSUserActivityTypeBrowsingWeb {
            if let url = activity.webpageURL {
                main.openSiteLink(url)
                break
            }
        }
    }

    func scene(_ scene: UIScene, openURLContexts URLContexts: Set<UIOpenURLContext>) {
        SceneDelegateProxy.shared.scene(scene, openURLContexts: URLContexts)
    }

    func scene(_ scene: UIScene, continue userActivity: NSUserActivity) {
        SceneDelegateProxy.shared.scene(scene, continue: userActivity)

        // iOS 1.0: a shared https://sahrah.geddo.online/... link tapped while the app was running: open that page in the web view
        if userActivity.activityType == NSUserActivityTypeBrowsingWeb, let url = userActivity.webpageURL,
           let main = window?.rootViewController as? MainViewController {
            main.openSiteLink(url)
        }
    }
}
