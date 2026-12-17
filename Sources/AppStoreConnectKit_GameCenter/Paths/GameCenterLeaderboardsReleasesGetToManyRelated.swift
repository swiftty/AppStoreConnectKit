import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct GameCenterLeaderboardsReleasesGetToManyRelated: Endpoint {
    public typealias Response = GameCenterLeaderboardReleasesResponse

    public var path: String {
        return "/v1/gameCenterLeaderboards/\(id)/releases"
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
            URLQueryItem(name: "filter[live]", value: parameters.filter[.live]?.joined(separator: ",")),
            URLQueryItem(name: "filter[gameCenterDetail]", value: parameters.filter[.gameCenterDetail]?.joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterLeaderboardReleases]", value: parameters.fields[.gameCenterLeaderboardReleases]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterDetails]", value: parameters.fields[.gameCenterDetails]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterLeaderboards]", value: parameters.fields[.gameCenterLeaderboards]?.map(\.rawValue).joined(separator: ",")),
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

    /// - 200: List of GameCenterLeaderboardReleases
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(GameCenterLeaderboardReleasesResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var filter: Filter = Filter()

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

        public struct Filter: Hashable, Sendable {
            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<Filter, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
        }

        public struct Fields: Hashable, Sendable {
            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<Fields, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
        }

        public struct FieldsGameCenterLeaderboardReleases: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var live: Self { Self(rawValue: "live") }
            public static var gameCenterDetail: Self { Self(rawValue: "gameCenterDetail") }
            public static var gameCenterLeaderboard: Self { Self(rawValue: "gameCenterLeaderboard") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsGameCenterDetails: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var arcadeEnabled: Self { Self(rawValue: "arcadeEnabled") }
            public static var challengeEnabled: Self { Self(rawValue: "challengeEnabled") }
            public static var app: Self { Self(rawValue: "app") }
            public static var gameCenterAppVersions: Self { Self(rawValue: "gameCenterAppVersions") }
            public static var gameCenterGroup: Self { Self(rawValue: "gameCenterGroup") }
            public static var gameCenterLeaderboards: Self { Self(rawValue: "gameCenterLeaderboards") }
            public static var gameCenterLeaderboardsV2: Self { Self(rawValue: "gameCenterLeaderboardsV2") }
            public static var gameCenterLeaderboardSets: Self { Self(rawValue: "gameCenterLeaderboardSets") }
            public static var gameCenterLeaderboardSetsV2: Self { Self(rawValue: "gameCenterLeaderboardSetsV2") }
            public static var gameCenterAchievements: Self { Self(rawValue: "gameCenterAchievements") }
            public static var gameCenterAchievementsV2: Self { Self(rawValue: "gameCenterAchievementsV2") }
            public static var gameCenterActivities: Self { Self(rawValue: "gameCenterActivities") }
            public static var gameCenterChallenges: Self { Self(rawValue: "gameCenterChallenges") }
            public static var defaultLeaderboard: Self { Self(rawValue: "defaultLeaderboard") }
            public static var defaultLeaderboardV2: Self { Self(rawValue: "defaultLeaderboardV2") }
            public static var defaultGroupLeaderboard: Self { Self(rawValue: "defaultGroupLeaderboard") }
            public static var defaultGroupLeaderboardV2: Self { Self(rawValue: "defaultGroupLeaderboardV2") }
            public static var achievementReleases: Self { Self(rawValue: "achievementReleases") }
            public static var activityReleases: Self { Self(rawValue: "activityReleases") }
            public static var challengeReleases: Self { Self(rawValue: "challengeReleases") }
            public static var leaderboardReleases: Self { Self(rawValue: "leaderboardReleases") }
            public static var leaderboardSetReleases: Self { Self(rawValue: "leaderboardSetReleases") }
            public static var blockedPlayers: Self { Self(rawValue: "blockedPlayers") }
            public static var challengesMinimumPlatformVersions: Self { Self(rawValue: "challengesMinimumPlatformVersions") }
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
            public static var groupLeaderboard: Self { Self(rawValue: "groupLeaderboard") }
            public static var gameCenterLeaderboardSets: Self { Self(rawValue: "gameCenterLeaderboardSets") }
            public static var localizations: Self { Self(rawValue: "localizations") }
            public static var releases: Self { Self(rawValue: "releases") }
            public static var activity: Self { Self(rawValue: "activity") }
            public static var challenge: Self { Self(rawValue: "challenge") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var gameCenterDetail: Self { Self(rawValue: "gameCenterDetail") }
            public static var gameCenterLeaderboard: Self { Self(rawValue: "gameCenterLeaderboard") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == GameCenterLeaderboardsReleasesGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'live'
    public static var live: RelationKey<GameCenterLeaderboardsReleasesGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[live]"))
    }
}

extension RelationKey where Group == GameCenterLeaderboardsReleasesGetToManyRelated.Parameters.Filter {
    /// filter by id(s) of related 'gameCenterDetail'
    public static var gameCenterDetail: RelationKey<GameCenterLeaderboardsReleasesGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[gameCenterDetail]"))
    }
}

extension RelationKey where Group == GameCenterLeaderboardsReleasesGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterLeaderboardReleases
    public static var gameCenterLeaderboardReleases: RelationKey<GameCenterLeaderboardsReleasesGetToManyRelated.Parameters.Fields, [GameCenterLeaderboardsReleasesGetToManyRelated.Parameters.FieldsGameCenterLeaderboardReleases]?> {
        .init(Relation(key: "fields[gameCenterLeaderboardReleases]"))
    }
}

extension RelationKey where Group == GameCenterLeaderboardsReleasesGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterDetails
    public static var gameCenterDetails: RelationKey<GameCenterLeaderboardsReleasesGetToManyRelated.Parameters.Fields, [GameCenterLeaderboardsReleasesGetToManyRelated.Parameters.FieldsGameCenterDetails]?> {
        .init(Relation(key: "fields[gameCenterDetails]"))
    }
}

extension RelationKey where Group == GameCenterLeaderboardsReleasesGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterLeaderboards
    public static var gameCenterLeaderboards: RelationKey<GameCenterLeaderboardsReleasesGetToManyRelated.Parameters.Fields, [GameCenterLeaderboardsReleasesGetToManyRelated.Parameters.FieldsGameCenterLeaderboards]?> {
        .init(Relation(key: "fields[gameCenterLeaderboards]"))
    }
}
