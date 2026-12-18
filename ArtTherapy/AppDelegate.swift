import UIKit
import Kingfisher

@main
class AppDelegate: UIResponder, UIApplicationDelegate {

    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        configureKingfisher()
        return true
    }

    private func configureKingfisher() {
        let modifier = AnyModifier { request in
            var modifiedRequest = request
            modifiedRequest.setValue(
                "Mozilla/5.0 (iPhone; CPU iPhone OS 17_2 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.2 Mobile/15E148 Safari/604.1",
                forHTTPHeaderField: "User-Agent"
            )
            modifiedRequest.setValue("https://www.artic.edu/", forHTTPHeaderField: "Referer")
            return modifiedRequest
        }
        KingfisherManager.shared.defaultOptions = [.requestModifier(modifier)]
    }

    // MARK: UISceneSession Lifecycle

    func application(
        _ application: UIApplication,
        configurationForConnecting connectingSceneSession: UISceneSession,
        options: UIScene.ConnectionOptions
    ) -> UISceneConfiguration {
        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }
}
