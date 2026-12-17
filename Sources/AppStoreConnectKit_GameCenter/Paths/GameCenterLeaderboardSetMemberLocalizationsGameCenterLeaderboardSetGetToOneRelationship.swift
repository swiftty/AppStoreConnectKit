import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct GameCenterLeaderboardSetMemberLocalizationsGameCenterLeaderboardSetGetToOneRelationship: Endpoint {
    public typealias Response = GameCenterLeaderboardSetMemberLocalizationGameCenterLeaderboardSetLinkageResponse

    public var path: String {
        return "/v1/gameCenterLeaderboardSetMemberLocalizations/\(id)/relationships/gameCenterLeaderboardSet"
    }

    /// the id of the requested resource
    public var id: String

    public typealias Parameters = Never

    public init(id: String) {
        self.id = id
    }

    public func request(with baseURL: URL) throws -> URLRequest? {
        var components = URLComponents(url: baseURL, resolvingAgainstBaseURL: true)
        components?.path = path
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: Related linkage
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(GameCenterLeaderboardSetMemberLocalizationGameCenterLeaderboardSetLinkageResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }
}
