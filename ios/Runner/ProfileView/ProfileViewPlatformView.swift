import SwiftUI
import Flutter

class ProfileViewPlatformView: NSObject, FlutterPlatformView {
    private var hostingController: UIHostingController<ProfileView>

    init(frame: CGRect, viewIdentifier viewId: Int64, arguments args: Any?, messenger: FlutterBinaryMessenger) {
        let channel = FlutterMethodChannel(name: "profile_view_channel", binaryMessenger: messenger)

        var profileView = ProfileView(methodChannel: channel)

        hostingController = UIHostingController(rootView: profileView)
        hostingController.view.frame = frame
        super.init()
    }

    func view() -> UIView {
        return hostingController.view
    }
}

