
import SwiftUI

public struct PanelLauncher: View {
    @State private var showPanel = false
    @GestureState private var drag = CGSize.zero

    @AppStorage("SL_Position_X")
    private var savedX = 0.0

    @AppStorage("SL_Position_Y")
    private var savedY = 0.0

    private let gold = Color(
        red: 0.92,
        green: 0.76,
        blue: 0.42
    )

    public init() {}

    public var body: some View {
        Button {
            showPanel = true
        } label: {
            VStack(spacing: 3) {
                Image(systemName: "crown.fill")
                    .font(.system(size: 23))

                Text("SL")
                    .font(.caption.bold())
            }
            .foregroundColor(gold)
            .frame(width: 60, height: 60)
            .background(Color.black)
            .clipShape(Circle())
            .overlay(
                Circle()
                    .stroke(gold, lineWidth: 2)
            )
            .shadow(color: gold.opacity(0.5), radius: 8)
        }
        .offset(
            x: CGFloat(savedX) + drag.width,
            y: CGFloat(savedY) + drag.height
        )
        .gesture(
            DragGesture(minimumDistance: 10)
                .updating($drag) { value, state, _ in
                    state = value.translation
                }
                .onEnded { value in
                    savedX += Double(value.translation.width)
                    savedY += Double(value.translation.height)
                }
        )
        .sheet(isPresented: $showPanel) {
            VStack {
                HStack {
                    Button("إغلاق") {
                        showPanel = false
                    }
                    .foregroundColor(gold)

                    Spacer()

                    Button("إعادة مكان الزر") {
                        savedX = 0
                        savedY = 0
                    }
                    .foregroundColor(gold)
                }
                .padding()

                ControlPanel()
            }
            .background(Color.black)
            .preferredColorScheme(.dark)
        }
    }
}
