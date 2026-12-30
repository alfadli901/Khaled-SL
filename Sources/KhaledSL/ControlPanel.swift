import SwiftUI

public struct ControlPanel: View {
    @State private var selected = 1
    @State private var muted = false

    public init() {}

    public var body: some View {
        VStack(spacing: 20) {
            Text("Khaled SL")
                .font(.title.bold())

            Text("لوحة التحكم")

            LazyVGrid(columns: Array(
                repeating: GridItem(.flexible()),
                count: 5
            )) {
                ForEach(1...10, id: \.self) { seat in
                    Button("\(seat)") {
                        selected = seat
                    }
                    .padding(12)
                    .background(selected == seat
                        ? Color.blue : Color.gray)
                    .cornerRadius(15)
                }
            }

            Toggle("كتم المايك", isOn: $muted)

            Text("المقعد المختار: \(selected)")
        }
        .padding(20)
        .foregroundColor(.white)
        .background(Color.black)
        .cornerRadius(25)
    }
}
