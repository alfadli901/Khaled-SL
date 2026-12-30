
import SwiftUI

public struct ControlPanel: View {

    @State private var page: Int? = nil
    @State private var selected = 1
    @State private var enabled = false
    @State private var speed = 1.0

    @State private var lockedSeats: Set<Int> = []
    @State private var occupiedSeats: Set<Int> = []
    @State private var currentSeat: Int? = nil

    @State private var quickJoin = false
    @State private var fastMode = false
    @State private var status = "جاهز"

    private let gold = Color(
        red: 0.92, green: 0.76, blue: 0.42
    )

    private let blue = Color(
        red: 0.23, green: 0.49, blue: 0.95
    )

    private let sections = [
        ("المايكات", "المقاعد والانتظار والمدة", "mic.fill"),
        ("الخاطف", "إعدادات الحركة", "bolt.fill"),
        ("الإرسال والاستجابة", "الشبكة والأولوية", "paperplane.fill"),
        ("الشبح", "الظهور والخصوصية", "eye.slash.fill"),
        ("القوائم والنزول", "إعدادات التنقل", "list.bullet"),
        ("قفل وفتح المايكات", "إدارة المقاعد الصوتية", "lock.fill"),
        ("صلاحيات الأدمن", "الصلاحيات والسجلات", "shield.fill")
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
                    VStack(spacing: 18) {

                        Text(sections[index].0)
                            .font(.title3.bold())
                            .foregroundColor(gold)

                        if index == 0 {
                            microphonePanel
                        } else if index == 5 {
                            seatGrid

                            actionButton(
                                lockedSeats.contains(selected)
                                ? "فتح المايك" : "قفل المايك",
                                icon: lockedSeats.contains(selected)
                                ? "lock.open.fill" : "lock.fill"
                            ) {
                                toggleLock()
                            }

                            Text(status)
                                .foregroundColor(gold)

                        } else if index == 1 {

                            Toggle(
                                "تفعيل الخاطف التجريبي",
                                isOn: $fastMode
                            )
                            .tint(gold)

                            Text("اختيار المقعد")
                            seatGrid

                            actionButton(
                                "طلب المقعد",
                                icon: "bolt.fill"
                            ) {
                                takeSeat()
                            }

                            Text(status)
                                .foregroundColor(gold)

                        } else if index == 4 {

                            actionButton(
                                "نزول من المايك",
                                icon: "arrow.uturn.backward"
                            ) {
                                leaveSeat()
                            }

                            Text(status)
                                .foregroundColor(gold)

                        } else {

                            Toggle(
                                "تفعيل تجريبي",
                                isOn: $enabled
                            )
                            .tint(gold)

                            Text("وضع المحاكاة")
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                    }
                    .padding(12)

                } else {

                    VStack(spacing: 0) {
                        ForEach(sections.indices, id: \.self) { i in

                            Button {
                                page = i
                            } label: {
                                HStack(spacing: 12) {

                                    Image(systemName: sections[i].2)
                                        .foregroundColor(gold)
                                        .frame(width: 30)

                                    VStack(
                                        alignment: .leading,
                                        spacing: 5
                                    ) {
                                        Text(sections[i].0)
                                            .font(.headline)
                                            .foregroundColor(.white)

                                        Text(sections[i].1)
                                            .font(.caption)
                                            .foregroundColor(.gray)
                                    }

                                    Spacer()

                                    Image(systemName: "chevron.left")
                                        .foregroundColor(.gray)
                                }
                                .padding(14)
                            }
                            .buttonStyle(.plain)

                            if i < sections.count - 1 {
                                Divider()
                            }
                        }
                    }
                    .background(Color.white.opacity(0.05))
                    .cornerRadius(18)
                }
            }

            Text("ALFADLI • V1.1")
                .font(.caption2.bold())
                .foregroundColor(gold)

            Text("LOCAL SIMULATION")
                .font(.caption2)
                .foregroundColor(.gray)
        }
        .padding(18)
        .foregroundColor(.white)
        .background(
            RoundedRectangle(cornerRadius: 26)
                .fill(
                    Color(
                        red: 0.04,
                        green: 0.05,
                        blue: 0.08
                    )
                )
        )
        .overlay(
            RoundedRectangle(cornerRadius: 26)
                .stroke(
                    gold.opacity(0.5),
                    lineWidth: 1
                )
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
                        selected = seat

                        if quickJoin && page == 0 {
                            takeSeat()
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
                                        ? blue : Color.clear,
                                        lineWidth: 2
                                    )
                            )
                    }
                    .buttonStyle(.plain)
                }
            }

            HStack(spacing: 12) {

                Label(
                    "مفتوح",
                    systemImage: "circle.fill"
                )
                .foregroundColor(.green)

                Label(
                    "مقفل",
                    systemImage: "circle.fill"
                )
                .foregroundColor(.red)

                Label(
                    "مأخوذ",
                    systemImage: "circle.fill"
                )
                .foregroundColor(.gray)
            }
            .font(.caption2)

            Text("الإطار الأزرق = مختار")
                .font(.caption2)
                .foregroundColor(blue)
        }
        .padding(12)
        .background(Color.white.opacity(0.05))
        .cornerRadius(18)
    }

    private var microphonePanel: some View {

        VStack(spacing: 14) {

            seatGrid

            Text("إجراءات سريعة")
                .font(.headline)
                .foregroundColor(gold)
                .frame(
                    maxWidth: .infinity,
                    alignment: .leading
                )

            HStack(spacing: 10) {

                actionButton(
                    "أخذ المايك",
                    icon: "mic.fill"
                ) {
                    takeSeat()
                }

                actionButton(
                    quickJoin
                    ? "الصعود مفعل"
                    : "صعود بنقرة واحدة",
                    icon: "hand.tap.fill",
                    active: quickJoin
                ) {
                    quickJoin.toggle()

                    status = quickJoin
                    ? "الصعود المباشر مفعل"
                    : "الصعود المباشر متوقف"
                }
            }

            actionButton(
                "نزول من المايك",
                icon: "arrow.uturn.backward"
            ) {
                leaveSeat()
            }

            HStack(spacing: 10) {

                actionButton(
                    "الخاطف",
                    icon: "bolt.fill",
                    active: fastMode
                ) {
                    fastMode.toggle()

                    status = fastMode
                    ? "الخاطف التجريبي مفعل"
                    : "الخاطف متوقف"
                }

                actionButton(
                    enabled ? "إيقاف" : "تشغيل",
                    icon: enabled
                    ? "stop.fill" : "play.fill",
                    active: enabled
                ) {
                    enabled.toggle()

                    if enabled {
                        takeSeat()
                    } else {
                        status = "تم الإيقاف"
                    }
                }
            }

            HStack {

                Circle()
                    .fill(Color.green)
                    .frame(width: 8, height: 8)

                Text("استجابة محلية مباشرة")
                    .font(.caption)
                    .foregroundColor(.green)

                Spacer()
            }

            if let seat = currentSeat {
                Text("المايك الحالي: \(seat)")
                    .foregroundColor(gold)
            }

            Text(status)
                .font(.caption)
                .foregroundColor(gold)
                .frame(maxWidth: .infinity)
                .padding(12)
                .background(Color.white.opacity(0.05))
                .cornerRadius(12)
        }
    }

    private func actionButton(
        _ title: String,
        icon: String,
        active: Bool = false,
        action: @escaping () -> Void
    ) -> some View {

        Button(action: action) {

            VStack(spacing: 8) {

                Image(systemName: icon)
                    .font(.system(size: 23))

                Text(title)
                    .font(.caption.bold())
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .frame(minHeight: 65)
            .padding(8)
            .foregroundColor(.white)
            .background(
                active
                ? Color.green.opacity(0.35)
                : blue.opacity(0.25)
            )
            .cornerRadius(16)
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(
                        active ? Color.green : blue,
                        lineWidth: 1
                    )
            )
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

        if currentSeat == selected {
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

        status = "تم أخذ المايك \(selected)"
    }

    private func leaveSeat() {

        if let seat = currentSeat {
            occupiedSeats.remove(seat)
        }

        currentSeat = nil
        status = "تم النزول من المايك"
    }

    private func toggleLock() {

        if lockedSeats.contains(selected) {

            lockedSeats.remove(selected)
            status = "تم فتح المايك \(selected)"

        } else {

            guard !occupiedSeats.contains(selected) else {
                status = "لا يمكن قفل مقعد مشغول"
                return
            }

            lockedSeats.insert(selected)
            status = "تم قفل المايك \(selected)"
        }
    }
}
