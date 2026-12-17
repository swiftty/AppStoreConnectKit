import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct GameCenterLeaderboardSetLocalizationsV2UpdateInstance: Endpoint {
    public typealias Response = GameCenterLeaderboardSetLocalizationV2Response

    public var path: String {
        return "/v2/gameCenterLeaderboardSetLocalizations/\(id)"
    }

    /// the id of the requested resource
    public var id: String

    public var parameters: Parameters

    public init(
        id: String,
        parameters: Parameters
    ) {
        self.id = id
        self.parameters = parameters
    }

    public func request(with baseURL: URL) throws -> URLRequest? {
        var components = URLComponents(url: baseURL, resolvingAgainstBaseURL: true)
        components?.path = path
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "PATCH"
        urlRequest?.httpBody = try JSONEncoder().encode(parameters.body)
        urlRequest?.setValue("application/json", forHTTPHeaderField: "Content-Type")
        return urlRequest
    }

    /// - 200: Single GameCenterLeaderboardSetLocalization
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 409: Request entity error(s)
    /// - 422: Unprocessable request entity error(s)
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(GameCenterLeaderboardSetLocalizationV2Response.self, from: data)
        case 400, 401, 403, 404, 409, 422, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        /// GameCenterLeaderboardSetLocalization representation
        public var body: GameCenterLeaderboardSetLocalizationV2UpdateRequest

        public init(body: GameCenterLeaderboardSetLocalizationV2UpdateRequest) {
            self.body = body
        }
    }
}
