import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct GameCenterLeaderboardSetLocalizationsGameCenterLeaderboardSetImageGetToOneRelated: Endpoint {
    public typealias Response = GameCenterLeaderboardSetImageResponse

    public var path: String {
        return "/v1/gameCenterLeaderboardSetLocalizations/\(id)/gameCenterLeaderboardSetImage"
    }

    /// the id of the requested resource
    public var id: String

    public var parameters: Parameters = Parameters()

    public init(
        id: String,
        parameters: Parameters = Parameters()
    ) {
        self.id = id
        self.parameters = parameters
    }

    public func request(with baseURL: URL) throws -> URLRequest? {
        var components = URLComponents(url: baseURL, resolvingAgainstBaseURL: true)
        components?.path = path
        components?.queryItems = [
            URLQueryItem(name: "fields[gameCenterLeaderboardSetImages]", value: parameters.fields[.gameCenterLeaderboardSetImages]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterLeaderboardSetLocalizations]", value: parameters.fields[.gameCenterLeaderboardSetLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: Single GameCenterLeaderboardSetImage
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(GameCenterLeaderboardSetImageResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var fields: Fields = Fields()

        /// comma-separated list of relationships to include
        public var include: [Include]?

        public init(include: [Include]? = nil) {
            self.include = include
        }

        public struct Fields: Hashable, Sendable {
            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<Fields, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
        }

        public struct FieldsGameCenterLeaderboardSetImages: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var fileSize: Self { Self(rawValue: "fileSize") }
            public static var fileName: Self { Self(rawValue: "fileName") }
            public static var imageAsset: Self { Self(rawValue: "imageAsset") }
            public static var uploadOperations: Self { Self(rawValue: "uploadOperations") }
            public static var assetDeliveryState: Self { Self(rawValue: "assetDeliveryState") }
            public static var gameCenterLeaderboardSetLocalization: Self { Self(rawValue: "gameCenterLeaderboardSetLocalization") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsGameCenterLeaderboardSetLocalizations: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var locale: Self { Self(rawValue: "locale") }
            public static var name: Self { Self(rawValue: "name") }
            public static var gameCenterLeaderboardSet: Self { Self(rawValue: "gameCenterLeaderboardSet") }
            public static var gameCenterLeaderboardSetImage: Self { Self(rawValue: "gameCenterLeaderboardSetImage") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public enum Include: String, Hashable, Codable, Sendable {
            case gameCenterLeaderboardSetLocalization
        }
    }
}

extension RelationKey where Group == GameCenterLeaderboardSetLocalizationsGameCenterLeaderboardSetImageGetToOneRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterLeaderboardSetImages
    public static var gameCenterLeaderboardSetImages: RelationKey<GameCenterLeaderboardSetLocalizationsGameCenterLeaderboardSetImageGetToOneRelated.Parameters.Fields, [GameCenterLeaderboardSetLocalizationsGameCenterLeaderboardSetImageGetToOneRelated.Parameters.FieldsGameCenterLeaderboardSetImages]?> {
        .init(Relation(key: "fields[gameCenterLeaderboardSetImages]"))
    }
}

extension RelationKey where Group == GameCenterLeaderboardSetLocalizationsGameCenterLeaderboardSetImageGetToOneRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterLeaderboardSetLocalizations
    public static var gameCenterLeaderboardSetLocalizations: RelationKey<GameCenterLeaderboardSetLocalizationsGameCenterLeaderboardSetImageGetToOneRelated.Parameters.Fields, [GameCenterLeaderboardSetLocalizationsGameCenterLeaderboardSetImageGetToOneRelated.Parameters.FieldsGameCenterLeaderboardSetLocalizations]?> {
        .init(Relation(key: "fields[gameCenterLeaderboardSetLocalizations]"))
    }
}
