import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct GameCenterAchievementsV2VersionsGetToManyRelated: Endpoint {
    public typealias Response = GameCenterAchievementVersionsV2Response

    public var path: String {
        return "/v2/gameCenterAchievements/\(id)/versions"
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
            URLQueryItem(name: "fields[gameCenterAchievementVersions]", value: parameters.fields[.gameCenterAchievementVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterAchievements]", value: parameters.fields[.gameCenterAchievements]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterAchievementLocalizations]", value: parameters.fields[.gameCenterAchievementLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit[].map { String($0) }),
            URLQueryItem(name: "limit[localizations]", value: parameters.limit[.localizations].map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of GameCenterAchievementVersions
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(GameCenterAchievementVersionsV2Response.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var fields: Fields = Fields()

        public var limit: LimitValue = LimitValue()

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

        public struct LimitValue: Hashable, Sendable {
            /// maximum resources per page
            public subscript() -> Int? {
                get { self[RelationKey<LimitValue, Int?>(Relation(key: "limit"))] }
                set { self[RelationKey<LimitValue, Int?>(Relation(key: "limit"))] = newValue }
            }

            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<LimitValue, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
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

        public struct FieldsGameCenterAchievements: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var referenceName: Self { Self(rawValue: "referenceName") }
            public static var vendorIdentifier: Self { Self(rawValue: "vendorIdentifier") }
            public static var points: Self { Self(rawValue: "points") }
            public static var showBeforeEarned: Self { Self(rawValue: "showBeforeEarned") }
            public static var repeatable: Self { Self(rawValue: "repeatable") }
            public static var archived: Self { Self(rawValue: "archived") }
            public static var activityProperties: Self { Self(rawValue: "activityProperties") }
            public static var gameCenterDetail: Self { Self(rawValue: "gameCenterDetail") }
            public static var gameCenterGroup: Self { Self(rawValue: "gameCenterGroup") }
            public static var activity: Self { Self(rawValue: "activity") }
            public static var versions: Self { Self(rawValue: "versions") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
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

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var achievement: Self { Self(rawValue: "achievement") }
            public static var localizations: Self { Self(rawValue: "localizations") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == GameCenterAchievementsV2VersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterAchievementVersions
    public static var gameCenterAchievementVersions: RelationKey<GameCenterAchievementsV2VersionsGetToManyRelated.Parameters.Fields, [GameCenterAchievementsV2VersionsGetToManyRelated.Parameters.FieldsGameCenterAchievementVersions]?> {
        .init(Relation(key: "fields[gameCenterAchievementVersions]"))
    }
}

extension RelationKey where Group == GameCenterAchievementsV2VersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterAchievements
    public static var gameCenterAchievements: RelationKey<GameCenterAchievementsV2VersionsGetToManyRelated.Parameters.Fields, [GameCenterAchievementsV2VersionsGetToManyRelated.Parameters.FieldsGameCenterAchievements]?> {
        .init(Relation(key: "fields[gameCenterAchievements]"))
    }
}

extension RelationKey where Group == GameCenterAchievementsV2VersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterAchievementLocalizations
    public static var gameCenterAchievementLocalizations: RelationKey<GameCenterAchievementsV2VersionsGetToManyRelated.Parameters.Fields, [GameCenterAchievementsV2VersionsGetToManyRelated.Parameters.FieldsGameCenterAchievementLocalizations]?> {
        .init(Relation(key: "fields[gameCenterAchievementLocalizations]"))
    }
}

extension RelationKey where Group == GameCenterAchievementsV2VersionsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related localizations returned (when they are included)
    public static var localizations: RelationKey<GameCenterAchievementsV2VersionsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[localizations]"))
    }
}
