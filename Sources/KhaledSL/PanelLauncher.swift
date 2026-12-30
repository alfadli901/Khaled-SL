import SwiftUI

public struct PanelLauncher: View {
    @State private var showPanel = false

    public init() {}

    public var body: some View {
        Button {
            showPanel = true
        } label: {
            VStack(spacing: 3) {
                Image(systemName: "crown.fill")
                    .font(.system(size: 22))

                Text("SL")
                    .font(.caption.bold())
            }
            .foregroundColor(.black)
            .frame(width: 60, height: 60)
            .background(Color.yellow)
            .clipShape(Circle())
            .shadow(radius: 8)
        }
        .sheet(isPresented: $showPanel) {
            VStack {
                HStack {
                    Spacer()
                    Button("إغلاق") {
                        showPanel = false
                    }
                    .foregroundColor(.yellow)
                }
                .padding()

                ControlPanel()
            }
            .background(Color.black)
            .preferredColorScheme(.dark)
        }
    }
}
