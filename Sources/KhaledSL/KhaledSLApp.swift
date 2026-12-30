import SwiftUI
import UIKit

public final class KhaledSL {
    @MainActor
    public static func makePanel() -> UIViewController {
        UIHostingController(
            rootView: ControlPanel()
                .preferredColorScheme(.dark)
        )
    }
}
