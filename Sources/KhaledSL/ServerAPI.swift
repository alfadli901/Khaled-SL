
import Foundation
import Combine

@MainActor
public final class ServerAPI: ObservableObject {

    public static let shared = ServerAPI()

    @Published public private(set) var isConnected = false
    @Published public private(set) var latency: Double = 0
    @Published public private(set) var status = "OFFLINE"

    private let session: URLSession

    private init() {

        let configuration = URLSessionConfiguration.default

        configuration.timeoutIntervalForRequest = 10
        configuration.timeoutIntervalForResource = 20

        session = URLSession(configuration: configuration)
    }

    public func checkConnection(
        to url: URL
    ) async {

        guard url.scheme == "https" else {

            status = "HTTPS REQUIRED"
            isConnected = false
            return
        }

        status = "CONNECTING"

        let start = DispatchTime.now().uptimeNanoseconds

        do {

            var request = URLRequest(url: url)
            request.httpMethod = "GET"

            let (_, response) = try await session.data(
                for: request
            )

            guard let http = response as? HTTPURLResponse,
                  (200...299).contains(http.statusCode) else {

                status = "SERVER ERROR"
                isConnected = false
                return
            }

            let end = DispatchTime.now().uptimeNanoseconds

            latency = Double(end - start) / 1_000_000

            isConnected = true
            status = "ONLINE"

        } catch {

            isConnected = false
            latency = 0
            status = "CONNECTION FAILED"
        }
    }

    public func disconnect() {

        isConnected = false
        latency = 0
        status = "OFFLINE"
    }
}
