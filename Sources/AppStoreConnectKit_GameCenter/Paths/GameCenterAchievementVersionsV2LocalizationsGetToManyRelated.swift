import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct GameCenterAchievementVersionsV2LocalizationsGetToManyRelated: Endpoint {
    public typealias Response = GameCenterAchievementLocalizationsV2Response

    public var path: String {
        return "/v2/gameCenterAchievementVersions/\(id)/localizations"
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
            URLQueryItem(name: "fields[gameCenterAchievementLocalizations]", value: parameters.fields[.gameCenterAchievementLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterAchievementVersions]", value: parameters.fields[.gameCenterAchievementVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterAchievementImages]", value: parameters.fields[.gameCenterAchievementImages]?.map(\.rawValue).joined(separator: ",")),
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

    /// - 200: List of GameCenterAchievementLocalizations
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(GameCenterAchievementLocalizationsV2Response.self, from: data)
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

        public struct FieldsGameCenterAchievementLocalizations: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var locale: Self { Self(rawValue: "locale") }
            public static var name: Self { Self(rawValue: "name") }
            public static var beforeEarnedDescription: Self { Self(rawValue: "beforeEarnedDescription") }
            public static var afterEarnedDescription: Self { Self(rawValue: "afterEarnedDescription") }
            public static var version: Self { Self(rawValue: "version") }
            public static var image: Self { Self(rawValue: "image") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsGameCenterAchievementVersions: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var version: Self { Self(rawValue: "version") }
            public static var state: Self { Self(rawValue: "state") }
            public static var achievement: Self { Self(rawValue: "achievement") }
            public static var localizations: Self { Self(rawValue: "localizations") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsGameCenterAchievementImages: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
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

extension RelationKey where Group == GameCenterAchievementVersionsV2LocalizationsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterAchievementLocalizations
    public static var gameCenterAchievementLocalizations: RelationKey<GameCenterAchievementVersionsV2LocalizationsGetToManyRelated.Parameters.Fields, [GameCenterAchievementVersionsV2LocalizationsGetToManyRelated.Parameters.FieldsGameCenterAchievementLocalizations]?> {
        .init(Relation(key: "fields[gameCenterAchievementLocalizations]"))
    }
}

extension RelationKey where Group == GameCenterAchievementVersionsV2LocalizationsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterAchievementVersions
    public static var gameCenterAchievementVersions: RelationKey<GameCenterAchievementVersionsV2LocalizationsGetToManyRelated.Parameters.Fields, [GameCenterAchievementVersionsV2LocalizationsGetToManyRelated.Parameters.FieldsGameCenterAchievementVersions]?> {
        .init(Relation(key: "fields[gameCenterAchievementVersions]"))
    }
}

extension RelationKey where Group == GameCenterAchievementVersionsV2LocalizationsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterAchievementImages
    public static var gameCenterAchievementImages: RelationKey<GameCenterAchievementVersionsV2LocalizationsGetToManyRelated.Parameters.Fields, [GameCenterAchievementVersionsV2LocalizationsGetToManyRelated.Parameters.FieldsGameCenterAchievementImages]?> {
        .init(Relation(key: "fields[gameCenterAchievementImages]"))
    }
}
