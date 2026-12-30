
import SwiftUI

@MainActor
public struct ControlPanel: View {

    @ObservedObject private var engine = CommandEngine.shared
    @ObservedObject private var server = ServerAPI.shared

    @State private var page: Int? = nil
    @State private var selected = 1
    @State private var currentSeat: Int? = nil
    @State private var lockedSeats: Set<Int> = []
    @State private var occupiedSeats: Set<Int> = []

    @State private var quickJoin = false
    @State private var fastMode = false
    @State private var enabled = false
    @State private var status = "جاهز"

    private let gold = Color(
        red: 0.92, green: 0.76, blue: 0.42
    )

    private let sections = [
        ("المايكات", "mic.fill"),
        ("الخاطف", "bolt.fill"),
        ("الإرسال والاستجابة", "paperplane.fill"),
        ("الشبح", "eye.slash.fill"),
        ("القوائم والنزول", "list.bullet"),
        ("قفل وفتح المايكات", "lock.fill"),
        ("صلاحيات الأدمن", "shield.fill")
    ]

    public init() {}

    public var body: some View {

        VStack(spacing: 16) {

            HStack {

                Button {
                    page = nil
                } label: {
                    Image(systemName: "chevron.left")
                        .foregroundColor(gold)
                }

                Spacer()

                VStack(spacing: 5) {

                    Image(systemName: "crown.fill")
                        .font(.system(size: 28))
                        .foregroundColor(gold)

                    Text("KHALED SL")
                        .font(.title2.bold())
                        .foregroundColor(gold)

                    Text("PRIVATE EDITION")
                        .font(.caption2)
                        .foregroundColor(.gray)
                }

                Spacer()
            }

            ScrollView {

                if let index = page {

                    VStack(spacing: 16) {

                        Text(sections[index].0)
                            .font(.title3.bold())
                            .foregroundColor(gold)

                        switch index {

                        case 0:

                            seatGrid

                            HStack {

                                commandButton(
                                    "أخذ المايك",
                                    icon: "mic.fill"
                                ) {
                                    takeSeat()
                                }

                                commandButton(
                                    "صعود بنقرة واحدة",
                                    icon: "hand.tap.fill",
                                    active: quickJoin
                                ) {
                                    quickJoin.toggle()
                                }
                            }

                            commandButton(
                                "نزول من المايك",
                                icon: "arrow.uturn.backward"
                            ) {
                                leaveSeat()
                            }

                            HStack {

                                commandButton(
                                    "الخاطف",
                                    icon: "bolt.fill",
                                    active: fastMode
                                ) {
                                    fastMode.toggle()
                                }

                                commandButton(
                                    enabled ? "إيقاف" : "تشغيل",
                                    icon: enabled
                                    ? "stop.fill" : "play.fill",
                                    active: enabled
                                ) {
                                    enabled.toggle()

                                    if enabled {
                                        takeSeat()
                                    }
                                }
                            }

                        case 1:

                            seatGrid

                            Toggle(
                                "تفعيل الخاطف",
                                isOn: $fastMode
                            )
                            .tint(gold)

                            commandButton(
                                "طلب المقعد",
                                icon: "bolt.fill"
                            ) {
                                takeSeat()
                            }

                        case 2:

                            Text("زمن التنفيذ المحلي")
                                .foregroundColor(.gray)

                            Text(
                                "\(engine.responseTime, specifier: "%.3f") ms"
                            )
                            .font(.system(size: 34, weight: .bold))
                            .foregroundColor(.green)

                            Text("CMD: \(engine.commandCount)")

                            Text("حالة الخادم: \(server.status)")

                            if server.isConnected {

                                Text(
                                    "Server: \(server.latency, specifier: "%.1f") ms"
                                )
                                .foregroundColor(.green)
                            }

                            commandButton(
                                "اختبار الاستجابة",
                                icon: "speedometer"
                            ) {
                                status = "تم اختبار التنفيذ المحلي"
                            }

                            Button("تصفير العداد") {
                                engine.reset()
                            }
                            .foregroundColor(gold)

                        case 3:

                            Image(systemName: "eye.slash.fill")
                                .font(.system(size: 35))
                                .foregroundColor(gold)

                            Text("إعدادات الخصوصية")

                            Text("يتطلب دعم الخادم")
                                .font(.caption)
                                .foregroundColor(.gray)

                        case 4:

                            commandButton(
                                "نزول من المايك",
                                icon: "arrow.uturn.backward"
                            ) {
                                leaveSeat()
                            }

                        case 5:

                            seatGrid

                            commandButton(
                                lockedSeats.contains(selected)
                                ? "فتح المايك" : "قفل المايك",
                                icon: lockedSeats.contains(selected)
                                ? "lock.open.fill" : "lock.fill"
                            ) {
                                toggleLock()
                            }

                        case 6:

                            Image(systemName: "shield.fill")
                                .font(.system(size: 35))
                                .foregroundColor(gold)

                            Text("ALFADLI")

                            Text("لوحة الإدارة المحلية")

                            Text("المقاعد المقفلة: \(lockedSeats.count)")

                            Text("المقاعد المشغولة: \(occupiedSeats.count)")

                            commandButton(
                                "إعادة ضبط الإعدادات",
                                icon: "arrow.clockwise"
                            ) {
                                lockedSeats.removeAll()
                                occupiedSeats.removeAll()
                                currentSeat = nil
                                selected = 1
                                enabled = false
                                fastMode = false
                                quickJoin = false
                                status = "تمت إعادة الضبط"
                            }

                        default:

                            EmptyView()
                        }

                        Text(status)
                            .font(.caption)
                            .foregroundColor(gold)
                            .frame(maxWidth: .infinity)
                            .padding(12)
                            .background(Color.white.opacity(0.05))
                            .cornerRadius(12)
                    }
                    .padding(12)

                } else {

                    VStack(spacing: 0) {

                        ForEach(sections.indices, id: \.self) { i in

                            Button {
                                page = i
                            } label: {

                                HStack(spacing: 12) {

                                    Image(systemName: sections[i].1)
                                        .foregroundColor(gold)
                                        .frame(width: 30)

                                    Text(sections[i].0)
                                        .foregroundColor(.white)

                                    Spacer()

                                    Image(systemName: "chevron.left")
                                        .foregroundColor(.gray)
                                }
                                .padding(16)
                            }
                            .buttonStyle(.plain)

                            Divider()
                        }
                    }
                    .background(Color.white.opacity(0.05))
                    .cornerRadius(18)
                }
            }

            HStack {

                Circle()
                    .fill(server.isConnected ? Color.green : Color.gray)
                    .frame(width: 8, height: 8)

                Text(server.isConnected ? "ONLINE" : "OFFLINE")

                Spacer()

                Text(
                    "\(engine.responseTime, specifier: "%.3f") ms"
                )

                Text("CMD: \(engine.commandCount)")
            }
            .font(.caption2.monospacedDigit())
            .foregroundColor(gold)
            .padding(10)
            .background(Color.white.opacity(0.05))
            .cornerRadius(10)
            .environment(\.layoutDirection, .leftToRight)

            Text("ALFADLI • V1.3")
                .font(.caption2.bold())
                .foregroundColor(gold)

            Text("LOCAL MODE")
                .font(.caption2)
                .foregroundColor(.gray)
        }
        .padding(18)
        .foregroundColor(.white)
        .background(
            RoundedRectangle(cornerRadius: 26)
                .fill(
                    Color(red: 0.04, green: 0.05, blue: 0.08)
                )
        )
        .overlay(
            RoundedRectangle(cornerRadius: 26)
                .stroke(gold.opacity(0.5), lineWidth: 1)
        )
        .environment(\.layoutDirection, .rightToLeft)
        .preferredColorScheme(.dark)
    }

    private var seatGrid: some View {

        VStack(spacing: 12) {

            LazyVGrid(
                columns: Array(
                    repeating: GridItem(.flexible()),
                    count: 5
                ),
                spacing: 10
            ) {

                ForEach(1...10, id: \.self) { seat in

                    Button {

                        engine.execute("اختيار المقعد") {

                            selected = seat

                            if quickJoin && page == 0 {
                                takeSeat()
                            }
                        }

                    } label: {

                        Text("\(seat)")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .frame(height: 44)
                            .foregroundColor(seatColor(seat))
                            .background(
                                seatColor(seat).opacity(0.15)
                            )
                            .clipShape(Capsule())
                            .overlay(
                                Capsule()
                                    .stroke(
                                        selected == seat
                                        ? Color.blue : Color.clear,
                                        lineWidth: 2
                                    )
                            )
                    }
                    .buttonStyle(.plain)
                }
            }

            HStack {

                Label("مفتوح", systemImage: "circle.fill")
                    .foregroundColor(.green)

                Label("مقفل", systemImage: "circle.fill")
                    .foregroundColor(.red)

                Label("مأخوذ", systemImage: "circle.fill")
                    .foregroundColor(.gray)
            }
            .font(.caption2)
        }
        .padding(12)
        .background(Color.white.opacity(0.05))
        .cornerRadius(16)
    }

    private func commandButton(
        _ title: String,
        icon: String,
        active: Bool = false,
        action: @escaping () -> Void
    ) -> some View {

        Button {

            engine.execute(title) {
                action()
            }

        } label: {

            VStack(spacing: 8) {

                Image(systemName: icon)
                    .font(.system(size: 23))

                Text(title)
                    .font(.caption.bold())
            }
            .frame(maxWidth: .infinity)
            .frame(minHeight: 65)
            .padding(8)
            .foregroundColor(.white)
            .background(
                active
                ? Color.green.opacity(0.35)
                : Color.blue.opacity(0.25)
            )
            .cornerRadius(16)
        }
        .buttonStyle(.plain)
    }

    private func seatColor(_ seat: Int) -> Color {

        if lockedSeats.contains(seat) {
            return .red
        }

        if occupiedSeats.contains(seat) {
            return .gray
        }

        return .green
    }

    private func takeSeat() {

        guard !lockedSeats.contains(selected) else {
            status = "المايك مقفل"
            return
        }

        guard currentSeat != selected else {
            status = "أنت على هذا المايك"
            return
        }

        guard !occupiedSeats.contains(selected) else {
            status = "المايك مشغول"
            return
        }

        if let old = currentSeat {
            occupiedSeats.remove(old)
        }

        currentSeat = selected
        occupiedSeats.insert(selected)

        status = "تم اختيار المايك محلياً \(selected)"
    }

    private func leaveSeat() {

        if let seat = currentSeat {
            occupiedSeats.remove(seat)
        }

        currentSeat = nil
        status = "تم تحرير المقعد محلياً"
    }

    private func toggleLock() {

        if lockedSeats.contains(selected) {

            lockedSeats.remove(selected)
            status = "تم فتح المقعد محلياً"

        } else {

            guard !occupiedSeats.contains(selected) else {
                status = "المقعد مشغول"
                return
            }

            lockedSeats.insert(selected)
            status = "تم قفل المقعد محلياً"
        }
    }
}
