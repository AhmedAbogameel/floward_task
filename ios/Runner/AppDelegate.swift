import UIKit
import Flutter

@main
@objc class AppDelegate: FlutterAppDelegate {
    override func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        
        if let controller = window?.rootViewController as? FlutterViewController,
           let registrar = controller.registrar(forPlugin: "ProfileViewPlugin") {
            
            let factory = ProfileViewFactory(messenger: registrar.messenger())
            registrar.register(factory, withId: "ProfileView")

        }

        return super.application(application, didFinishLaunchingWithOptions: launchOptions)
    }
}
