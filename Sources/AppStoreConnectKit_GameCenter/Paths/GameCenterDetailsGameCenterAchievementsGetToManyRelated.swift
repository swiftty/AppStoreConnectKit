import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct GameCenterDetailsGameCenterAchievementsGetToManyRelated: Endpoint {
    public typealias Response = GameCenterAchievementsResponse

    public var path: String {
        return "/v1/gameCenterDetails/\(id)/gameCenterAchievements"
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
            URLQueryItem(name: "filter[referenceName]", value: parameters.filter[.referenceName]?.joined(separator: ",")),
            URLQueryItem(name: "filter[archived]", value: parameters.filter[.archived]?.joined(separator: ",")),
            URLQueryItem(name: "filter[id]", value: parameters.filter[.id]?.joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterAchievements]", value: parameters.fields[.gameCenterAchievements]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterDetails]", value: parameters.fields[.gameCenterDetails]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterGroups]", value: parameters.fields[.gameCenterGroups]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterAchievementLocalizations]", value: parameters.fields[.gameCenterAchievementLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterAchievementReleases]", value: parameters.fields[.gameCenterAchievementReleases]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterActivities]", value: parameters.fields[.gameCenterActivities]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit[].map { String($0) }),
            URLQueryItem(name: "limit[localizations]", value: parameters.limit[.localizations].map { String($0) }),
            URLQueryItem(name: "limit[releases]", value: parameters.limit[.releases].map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of GameCenterAchievements
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(GameCenterAchievementsResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var filter: Filter = Filter()

        public var fields: Fields = Fields()

        public var limit: LimitValue = LimitValue()

        /// comma-separated list of relationships to include
        public var include: [Include]?

        public init(include: [Include]? = nil) {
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
            public static var groupAchievement: Self { Self(rawValue: "groupAchievement") }
            public static var localizations: Self { Self(rawValue: "localizations") }
            public static var releases: Self { Self(rawValue: "releases") }
            public static var activity: Self { Self(rawValue: "activity") }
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

        public struct FieldsGameCenterGroups: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var referenceName: Self { Self(rawValue: "referenceName") }
            public static var gameCenterDetails: Self { Self(rawValue: "gameCenterDetails") }
            public static var gameCenterLeaderboards: Self { Self(rawValue: "gameCenterLeaderboards") }
            public static var gameCenterLeaderboardsV2: Self { Self(rawValue: "gameCenterLeaderboardsV2") }
            public static var gameCenterLeaderboardSets: Self { Self(rawValue: "gameCenterLeaderboardSets") }
            public static var gameCenterLeaderboardSetsV2: Self { Self(rawValue: "gameCenterLeaderboardSetsV2") }
            public static var gameCenterAchievements: Self { Self(rawValue: "gameCenterAchievements") }
            public static var gameCenterAchievementsV2: Self { Self(rawValue: "gameCenterAchievementsV2") }
            public static var gameCenterActivities: Self { Self(rawValue: "gameCenterActivities") }
            public static var gameCenterChallenges: Self { Self(rawValue: "gameCenterChallenges") }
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
            public static var gameCenterAchievement: Self { Self(rawValue: "gameCenterAchievement") }
            public static var gameCenterAchievementImage: Self { Self(rawValue: "gameCenterAchievementImage") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsGameCenterAchievementReleases: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var live: Self { Self(rawValue: "live") }
            public static var gameCenterDetail: Self { Self(rawValue: "gameCenterDetail") }
            public static var gameCenterAchievement: Self { Self(rawValue: "gameCenterAchievement") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsGameCenterActivities: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var referenceName: Self { Self(rawValue: "referenceName") }
            public static var vendorIdentifier: Self { Self(rawValue: "vendorIdentifier") }
            public static var playStyle: Self { Self(rawValue: "playStyle") }
            public static var minimumPlayersCount: Self { Self(rawValue: "minimumPlayersCount") }
            public static var maximumPlayersCount: Self { Self(rawValue: "maximumPlayersCount") }
            public static var supportsPartyCode: Self { Self(rawValue: "supportsPartyCode") }
            public static var archived: Self { Self(rawValue: "archived") }
            public static var properties: Self { Self(rawValue: "properties") }
            public static var gameCenterDetail: Self { Self(rawValue: "gameCenterDetail") }
            public static var gameCenterGroup: Self { Self(rawValue: "gameCenterGroup") }
            public static var achievements: Self { Self(rawValue: "achievements") }
            public static var achievementsV2: Self { Self(rawValue: "achievementsV2") }
            public static var leaderboards: Self { Self(rawValue: "leaderboards") }
            public static var leaderboardsV2: Self { Self(rawValue: "leaderboardsV2") }
            public static var versions: Self { Self(rawValue: "versions") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var gameCenterDetail: Self { Self(rawValue: "gameCenterDetail") }
            public static var gameCenterGroup: Self { Self(rawValue: "gameCenterGroup") }
            public static var groupAchievement: Self { Self(rawValue: "groupAchievement") }
            public static var localizations: Self { Self(rawValue: "localizations") }
            public static var releases: Self { Self(rawValue: "releases") }
            public static var activity: Self { Self(rawValue: "activity") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == GameCenterDetailsGameCenterAchievementsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'referenceName'
    public static var referenceName: RelationKey<GameCenterDetailsGameCenterAchievementsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[referenceName]"))
    }
}

extension RelationKey where Group == GameCenterDetailsGameCenterAchievementsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'archived'
    public static var archived: RelationKey<GameCenterDetailsGameCenterAchievementsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[archived]"))
    }
}

extension RelationKey where Group == GameCenterDetailsGameCenterAchievementsGetToManyRelated.Parameters.Filter {
    /// filter by id(s)
    public static var id: RelationKey<GameCenterDetailsGameCenterAchievementsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[id]"))
    }
}

extension RelationKey where Group == GameCenterDetailsGameCenterAchievementsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterAchievements
    public static var gameCenterAchievements: RelationKey<GameCenterDetailsGameCenterAchievementsGetToManyRelated.Parameters.Fields, [GameCenterDetailsGameCenterAchievementsGetToManyRelated.Parameters.FieldsGameCenterAchievements]?> {
        .init(Relation(key: "fields[gameCenterAchievements]"))
    }
}

extension RelationKey where Group == GameCenterDetailsGameCenterAchievementsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterDetails
    public static var gameCenterDetails: RelationKey<GameCenterDetailsGameCenterAchievementsGetToManyRelated.Parameters.Fields, [GameCenterDetailsGameCenterAchievementsGetToManyRelated.Parameters.FieldsGameCenterDetails]?> {
        .init(Relation(key: "fields[gameCenterDetails]"))
    }
}

extension RelationKey where Group == GameCenterDetailsGameCenterAchievementsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterGroups
    public static var gameCenterGroups: RelationKey<GameCenterDetailsGameCenterAchievementsGetToManyRelated.Parameters.Fields, [GameCenterDetailsGameCenterAchievementsGetToManyRelated.Parameters.FieldsGameCenterGroups]?> {
        .init(Relation(key: "fields[gameCenterGroups]"))
    }
}

extension RelationKey where Group == GameCenterDetailsGameCenterAchievementsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterAchievementLocalizations
    public static var gameCenterAchievementLocalizations: RelationKey<GameCenterDetailsGameCenterAchievementsGetToManyRelated.Parameters.Fields, [GameCenterDetailsGameCenterAchievementsGetToManyRelated.Parameters.FieldsGameCenterAchievementLocalizations]?> {
        .init(Relation(key: "fields[gameCenterAchievementLocalizations]"))
    }
}

extension RelationKey where Group == GameCenterDetailsGameCenterAchievementsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterAchievementReleases
    public static var gameCenterAchievementReleases: RelationKey<GameCenterDetailsGameCenterAchievementsGetToManyRelated.Parameters.Fields, [GameCenterDetailsGameCenterAchievementsGetToManyRelated.Parameters.FieldsGameCenterAchievementReleases]?> {
        .init(Relation(key: "fields[gameCenterAchievementReleases]"))
    }
}

extension RelationKey where Group == GameCenterDetailsGameCenterAchievementsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterActivities
    public static var gameCenterActivities: RelationKey<GameCenterDetailsGameCenterAchievementsGetToManyRelated.Parameters.Fields, [GameCenterDetailsGameCenterAchievementsGetToManyRelated.Parameters.FieldsGameCenterActivities]?> {
        .init(Relation(key: "fields[gameCenterActivities]"))
    }
}

extension RelationKey where Group == GameCenterDetailsGameCenterAchievementsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related localizations returned (when they are included)
    public static var localizations: RelationKey<GameCenterDetailsGameCenterAchievementsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[localizations]"))
    }
}

extension RelationKey where Group == GameCenterDetailsGameCenterAchievementsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related releases returned (when they are included)
    public static var releases: RelationKey<GameCenterDetailsGameCenterAchievementsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[releases]"))
    }
}
