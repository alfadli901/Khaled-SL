
import Foundation
import UIKit
import SwiftUI

@MainActor
public final class HostBridge {

    public static let shared = HostBridge()

    private weak var host: UIViewController?
    private weak var panel: UIViewController?

    private init() {}

    public func attach(
        to controller: UIViewController
    ) {
        host = controller
    }

    public var isAttached: Bool {
        host != nil
    }

    public func showPanel() {

        guard let host = host else {
            return
        }

        guard host.presentedViewController == nil else {
            return
        }

        let controller = UIHostingController(
            rootView: ControlPanel()
        )

        controller.modalPresentationStyle = .pageSheet

        if let sheet = controller.sheetPresentationController {

            sheet.detents = [.medium(), .large()]
            sheet.prefersGrabberVisible = true
        }

        panel = controller

        host.present(controller, animated: true)
    }

    public func hidePanel() {

        panel?.dismiss(animated: true)
        panel = nil
    }

    public func detach() {

        hidePanel()
        host = nil
    }
}
