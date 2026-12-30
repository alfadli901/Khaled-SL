
import SwiftUI
import UIKit

public final class KhaledSL {

    public static let version = "1.1"

    @MainActor
    public static func makePanel() -> UIViewController {
        UIHostingController(
            rootView: ControlPanel()
        )
    }

    @MainActor
    public static func makeLauncher() -> UIViewController {
        UIHostingController(
            rootView: PanelLauncher()
        )
    }
}
