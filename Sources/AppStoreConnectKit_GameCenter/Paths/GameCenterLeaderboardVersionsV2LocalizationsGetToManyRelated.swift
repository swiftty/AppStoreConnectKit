import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct GameCenterLeaderboardVersionsV2LocalizationsGetToManyRelated: Endpoint {
    public typealias Response = GameCenterLeaderboardLocalizationsV2Response

    public var path: String {
        return "/v2/gameCenterLeaderboardVersions/\(id)/localizations"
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
            URLQueryItem(name: "fields[gameCenterLeaderboardLocalizations]", value: parameters.fields[.gameCenterLeaderboardLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterLeaderboardVersions]", value: parameters.fields[.gameCenterLeaderboardVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterLeaderboardImages]", value: parameters.fields[.gameCenterLeaderboardImages]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit.map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of GameCenterLeaderboardLocalizations
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(GameCenterLeaderboardLocalizationsV2Response.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var fields: Fields = Fields()

        /// maximum resources per page
        public var limit: Int?

        /// comma-separated list of relationships to include
        public var include: [Include]?

        public init(
            limit: Int? = nil,
            include: [Include]? = nil
        ) {
            self.limit = limit
            self.include = include
        }

        public struct Fields: Hashable, Sendable {
            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<Fields, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
        }

        public struct FieldsGameCenterLeaderboardLocalizations: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var locale: Self { Self(rawValue: "locale") }
            public static var name: Self { Self(rawValue: "name") }
            public static var formatterOverride: Self { Self(rawValue: "formatterOverride") }
            public static var formatterSuffix: Self { Self(rawValue: "formatterSuffix") }
            public static var formatterSuffixSingular: Self { Self(rawValue: "formatterSuffixSingular") }
            public static var description: Self { Self(rawValue: "description") }
            public static var version: Self { Self(rawValue: "version") }
            public static var image: Self { Self(rawValue: "image") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsGameCenterLeaderboardVersions: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var version: Self { Self(rawValue: "version") }
            public static var state: Self { Self(rawValue: "state") }
            public static var leaderboard: Self { Self(rawValue: "leaderboard") }
            public static var localizations: Self { Self(rawValue: "localizations") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsGameCenterLeaderboardImages: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var fileSize: Self { Self(rawValue: "fileSize") }
            public static var fileName: Self { Self(rawValue: "fileName") }
            public static var imageAsset: Self { Self(rawValue: "imageAsset") }
            public static var uploadOperations: Self { Self(rawValue: "uploadOperations") }
            public static var assetDeliveryState: Self { Self(rawValue: "assetDeliveryState") }
            public static var localization: Self { Self(rawValue: "localization") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var version: Self { Self(rawValue: "version") }
            public static var image: Self { Self(rawValue: "image") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == GameCenterLeaderboardVersionsV2LocalizationsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterLeaderboardLocalizations
    public static var gameCenterLeaderboardLocalizations: RelationKey<GameCenterLeaderboardVersionsV2LocalizationsGetToManyRelated.Parameters.Fields, [GameCenterLeaderboardVersionsV2LocalizationsGetToManyRelated.Parameters.FieldsGameCenterLeaderboardLocalizations]?> {
        .init(Relation(key: "fields[gameCenterLeaderboardLocalizations]"))
    }
}

extension RelationKey where Group == GameCenterLeaderboardVersionsV2LocalizationsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterLeaderboardVersions
    public static var gameCenterLeaderboardVersions: RelationKey<GameCenterLeaderboardVersionsV2LocalizationsGetToManyRelated.Parameters.Fields, [GameCenterLeaderboardVersionsV2LocalizationsGetToManyRelated.Parameters.FieldsGameCenterLeaderboardVersions]?> {
        .init(Relation(key: "fields[gameCenterLeaderboardVersions]"))
    }
}

extension RelationKey where Group == GameCenterLeaderboardVersionsV2LocalizationsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterLeaderboardImages
    public static var gameCenterLeaderboardImages: RelationKey<GameCenterLeaderboardVersionsV2LocalizationsGetToManyRelated.Parameters.Fields, [GameCenterLeaderboardVersionsV2LocalizationsGetToManyRelated.Parameters.FieldsGameCenterLeaderboardImages]?> {
        .init(Relation(key: "fields[gameCenterLeaderboardImages]"))
    }
}
