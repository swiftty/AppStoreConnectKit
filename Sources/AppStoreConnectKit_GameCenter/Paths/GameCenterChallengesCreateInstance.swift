import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct GameCenterChallengesCreateInstance: Endpoint {
    public typealias Response = GameCenterChallengeResponse

    public var path: String {
        return "/v1/gameCenterChallenges"
    }

    public var parameters: Parameters

    public init(parameters: Parameters) {
        self.parameters = parameters
    }

    public func request(with baseURL: URL) throws -> URLRequest? {
        var components = URLComponents(url: baseURL, resolvingAgainstBaseURL: true)
        components?.path = path
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "POST"
        urlRequest?.httpBody = try JSONEncoder().encode(parameters.body)
        urlRequest?.setValue("application/json", forHTTPHeaderField: "Content-Type")
        return urlRequest
    }

    /// - 201: Single GameCenterChallenge
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 409: Request entity error(s)
    /// - 422: Unprocessable request entity error(s)
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 201:
            return try decoder.decode(GameCenterChallengeResponse.self, from: data)
        case 400, 401, 403, 409, 422, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        /// GameCenterChallenge representation
        public var body: GameCenterChallengeCreateRequest

        public init(body: GameCenterChallengeCreateRequest) {
            self.body = body
        }
    }
}
