import UIKit

@main
class AppDelegate: UIResponder, UIApplicationDelegate {

    // Mantén esto vacío: con escenas, la ventana vive en SceneDelegate
    // Si necesitas compatibilidad iOS 12-, puedes reintroducir `var window: UIWindow?`

    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        // Punto de entrada tras el lanzamiento
        return true
    }

    // MARK: - UISceneSession Lifecycle
    func application(_ application: UIApplication,
                     configurationForConnecting connectingSceneSession: UISceneSession,
                     options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }

    func application(_ application: UIApplication,
                     didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
        // Libera recursos de escenas descartadas si lo necesitas
    }
}
