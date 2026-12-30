
import Foundation
import Combine

@MainActor
public final class CommandEngine: ObservableObject {

    public static let shared = CommandEngine()

    @Published public private(set) var isRunning = false
    @Published public private(set) var responseTime: Double = 0
    @Published public private(set) var status = "جاهز"
    @Published public private(set) var commandCount = 0

    private init() {}

    @discardableResult
    public func execute(
        _ name: String,
        action: () -> Void
    ) -> Bool {

        guard !isRunning else {
            return false
        }

        isRunning = true

        let start = DispatchTime.now().uptimeNanoseconds

        defer {
            let end = DispatchTime.now().uptimeNanoseconds

            responseTime = Double(end - start) / 1_000_000

            isRunning = false
        }

        action()

        commandCount += 1
        status = "تم تنفيذ: \(name)"

        return true
    }

    public func reset() {
        guard !isRunning else { return }

        responseTime = 0
        commandCount = 0
        status = "جاهز"
    }
}
