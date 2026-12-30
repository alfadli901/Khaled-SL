
import SwiftUI

public struct ControlPanel: View {
    @State private var page: Int? = nil
    @State private var selected = 1
    @State private var enabled = false
    @State private var speed = 1.0

    private let gold = Color(
        red: 0.92, green: 0.76, blue: 0.42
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

                        if index == 0 || index == 5 {
                            LazyVGrid(
                                columns: Array(
                                    repeating: GridItem(.flexible()),
                                    count: 5
                                )
                            ) {
                                ForEach(1...10, id: \.self) { seat in
                                    Button {
                                        selected = seat
                                    } label: {
                                        Text("\(seat)")
                                            .frame(maxWidth: .infinity)
                                            .padding(12)
                                            .background(
                                                selected == seat
                                                ? gold : Color.white.opacity(0.08)
                                            )
                                            .foregroundColor(
                                                selected == seat
                                                ? .black : .white
                                            )
                                            .cornerRadius(12)
                                    }
                                }
                            }
                        }

                        Toggle("تفعيل تجريبي", isOn: $enabled)
                            .tint(gold)

                        Text("السرعة: \(speed, specifier: "%.1f")")

                        Slider(value: $speed, in: 1...10)
                            .tint(gold)

                        Text("وضع المحاكاة")
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                    .padding(16)
                } else {
                    VStack(spacing: 0) {
                        ForEach(sections.indices, id: \.self) { i in
                            Button {
                                page = i
                                enabled = false
                            } label: {
                                HStack(spacing: 12) {
                                    Image(systemName: sections[i].2)
                                        .foregroundColor(gold)
                                        .frame(width: 30)

                                    VStack(alignment: .leading, spacing: 5) {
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

                            if i < sections.count - 1 {
                                Divider()
                                    .background(Color.gray.opacity(0.3))
                            }
                        }
                    }
                    .background(Color.white.opacity(0.05))
                    .cornerRadius(18)
                }
            }

            Text("ALFADLI • V1.0")
                .font(.caption2.bold())
                .foregroundColor(gold)
        }
        .padding(18)
        .foregroundColor(.white)
        .background(
            RoundedRectangle(cornerRadius: 26)
                .fill(Color(red: 0.04, green: 0.05, blue: 0.08))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 26)
                .stroke(gold.opacity(0.5), lineWidth: 1)
        )
        .environment(\.layoutDirection, .rightToLeft)
        .preferredColorScheme(.dark)
    }
}
