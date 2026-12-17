import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct GameCenterLeaderboardsV2VersionsGetToManyRelated: Endpoint {
    public typealias Response = GameCenterLeaderboardVersionsV2Response

    public var path: String {
        return "/v2/gameCenterLeaderboards/\(id)/versions"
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
            URLQueryItem(name: "fields[gameCenterLeaderboardVersions]", value: parameters.fields[.gameCenterLeaderboardVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterLeaderboards]", value: parameters.fields[.gameCenterLeaderboards]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterLeaderboardLocalizations]", value: parameters.fields[.gameCenterLeaderboardLocalizations]?.map(\.rawValue).joined(separator: ",")),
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

    /// - 200: List of GameCenterLeaderboardVersions
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(GameCenterLeaderboardVersionsV2Response.self, from: data)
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

        public struct FieldsGameCenterLeaderboards: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var defaultFormatter: Self { Self(rawValue: "defaultFormatter") }
            public static var referenceName: Self { Self(rawValue: "referenceName") }
            public static var vendorIdentifier: Self { Self(rawValue: "vendorIdentifier") }
            public static var submissionType: Self { Self(rawValue: "submissionType") }
            public static var scoreSortType: Self { Self(rawValue: "scoreSortType") }
            public static var scoreRangeStart: Self { Self(rawValue: "scoreRangeStart") }
            public static var scoreRangeEnd: Self { Self(rawValue: "scoreRangeEnd") }
            public static var recurrenceStartDate: Self { Self(rawValue: "recurrenceStartDate") }
            public static var recurrenceDuration: Self { Self(rawValue: "recurrenceDuration") }
            public static var recurrenceRule: Self { Self(rawValue: "recurrenceRule") }
            public static var archived: Self { Self(rawValue: "archived") }
            public static var activityProperties: Self { Self(rawValue: "activityProperties") }
            public static var visibility: Self { Self(rawValue: "visibility") }
            public static var gameCenterDetail: Self { Self(rawValue: "gameCenterDetail") }
            public static var gameCenterGroup: Self { Self(rawValue: "gameCenterGroup") }
            public static var gameCenterLeaderboardSets: Self { Self(rawValue: "gameCenterLeaderboardSets") }
            public static var gameCenterScoreModerations: Self { Self(rawValue: "gameCenterScoreModerations") }
            public static var activity: Self { Self(rawValue: "activity") }
            public static var challenge: Self { Self(rawValue: "challenge") }
            public static var versions: Self { Self(rawValue: "versions") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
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

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var leaderboard: Self { Self(rawValue: "leaderboard") }
            public static var localizations: Self { Self(rawValue: "localizations") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == GameCenterLeaderboardsV2VersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterLeaderboardVersions
    public static var gameCenterLeaderboardVersions: RelationKey<GameCenterLeaderboardsV2VersionsGetToManyRelated.Parameters.Fields, [GameCenterLeaderboardsV2VersionsGetToManyRelated.Parameters.FieldsGameCenterLeaderboardVersions]?> {
        .init(Relation(key: "fields[gameCenterLeaderboardVersions]"))
    }
}

extension RelationKey where Group == GameCenterLeaderboardsV2VersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterLeaderboards
    public static var gameCenterLeaderboards: RelationKey<GameCenterLeaderboardsV2VersionsGetToManyRelated.Parameters.Fields, [GameCenterLeaderboardsV2VersionsGetToManyRelated.Parameters.FieldsGameCenterLeaderboards]?> {
        .init(Relation(key: "fields[gameCenterLeaderboards]"))
    }
}

extension RelationKey where Group == GameCenterLeaderboardsV2VersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterLeaderboardLocalizations
    public static var gameCenterLeaderboardLocalizations: RelationKey<GameCenterLeaderboardsV2VersionsGetToManyRelated.Parameters.Fields, [GameCenterLeaderboardsV2VersionsGetToManyRelated.Parameters.FieldsGameCenterLeaderboardLocalizations]?> {
        .init(Relation(key: "fields[gameCenterLeaderboardLocalizations]"))
    }
}

extension RelationKey where Group == GameCenterLeaderboardsV2VersionsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related localizations returned (when they are included)
    public static var localizations: RelationKey<GameCenterLeaderboardsV2VersionsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[localizations]"))
    }
}
