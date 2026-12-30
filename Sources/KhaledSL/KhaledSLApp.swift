
import SwiftUI

@main
struct KhaledSLApp: App {
    var body: some Scene {
        WindowGroup {
            ZStack(alignment: .bottomTrailing) {
                Color.black
                    .ignoresSafeArea()

                PanelLauncher()
                    .padding(30)
            }
            .preferredColorScheme(.dark)
        }
    }
}
