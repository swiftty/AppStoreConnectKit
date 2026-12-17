import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct GameCenterGroupsGetCollection: Endpoint {
    public typealias Response = GameCenterGroupsResponse

    public var path: String {
        return "/v1/gameCenterGroups"
    }

    public var parameters: Parameters = Parameters()

    public init(parameters: Parameters = Parameters()) {
        self.parameters = parameters
    }

    public func request(with baseURL: URL) throws -> URLRequest? {
        var components = URLComponents(url: baseURL, resolvingAgainstBaseURL: true)
        components?.path = path
        components?.queryItems = [
            URLQueryItem(name: "filter[gameCenterDetails]", value: parameters.filter[.gameCenterDetails]?.joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterGroups]", value: parameters.fields[.gameCenterGroups]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterDetails]", value: parameters.fields[.gameCenterDetails]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterLeaderboards]", value: parameters.fields[.gameCenterLeaderboards]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterLeaderboardSets]", value: parameters.fields[.gameCenterLeaderboardSets]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterAchievements]", value: parameters.fields[.gameCenterAchievements]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterActivities]", value: parameters.fields[.gameCenterActivities]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[gameCenterChallenges]", value: parameters.fields[.gameCenterChallenges]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit[].map { String($0) }),
            URLQueryItem(name: "limit[gameCenterAchievements]", value: parameters.limit[.gameCenterAchievements].map { String($0) }),
            URLQueryItem(name: "limit[gameCenterAchievementsV2]", value: parameters.limit[.gameCenterAchievementsV2].map { String($0) }),
            URLQueryItem(name: "limit[gameCenterActivities]", value: parameters.limit[.gameCenterActivities].map { String($0) }),
            URLQueryItem(name: "limit[gameCenterChallenges]", value: parameters.limit[.gameCenterChallenges].map { String($0) }),
            URLQueryItem(name: "limit[gameCenterDetails]", value: parameters.limit[.gameCenterDetails].map { String($0) }),
            URLQueryItem(name: "limit[gameCenterLeaderboardSets]", value: parameters.limit[.gameCenterLeaderboardSets].map { String($0) }),
            URLQueryItem(name: "limit[gameCenterLeaderboardSetsV2]", value: parameters.limit[.gameCenterLeaderboardSetsV2].map { String($0) }),
            URLQueryItem(name: "limit[gameCenterLeaderboards]", value: parameters.limit[.gameCenterLeaderboards].map { String($0) }),
            URLQueryItem(name: "limit[gameCenterLeaderboardsV2]", value: parameters.limit[.gameCenterLeaderboardsV2].map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of GameCenterGroups
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(GameCenterGroupsResponse.self, from: data)
        case 400, 401, 403, 429:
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
            public static var gameCenterScoreModerations: Self { Self(rawValue: "gameCenterScoreModerations") }
            public static var versions: Self { Self(rawValue: "versions") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsGameCenterLeaderboardSets: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var referenceName: Self { Self(rawValue: "referenceName") }
            public static var vendorIdentifier: Self { Self(rawValue: "vendorIdentifier") }
            public static var gameCenterDetail: Self { Self(rawValue: "gameCenterDetail") }
            public static var gameCenterGroup: Self { Self(rawValue: "gameCenterGroup") }
            public static var groupLeaderboardSet: Self { Self(rawValue: "groupLeaderboardSet") }
            public static var localizations: Self { Self(rawValue: "localizations") }
            public static var gameCenterLeaderboards: Self { Self(rawValue: "gameCenterLeaderboards") }
            public static var releases: Self { Self(rawValue: "releases") }
            public static var versions: Self { Self(rawValue: "versions") }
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
            public static var groupAchievement: Self { Self(rawValue: "groupAchievement") }
            public static var localizations: Self { Self(rawValue: "localizations") }
            public static var releases: Self { Self(rawValue: "releases") }
            public static var activity: Self { Self(rawValue: "activity") }
            public static var versions: Self { Self(rawValue: "versions") }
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

        public struct FieldsGameCenterChallenges: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var referenceName: Self { Self(rawValue: "referenceName") }
            public static var vendorIdentifier: Self { Self(rawValue: "vendorIdentifier") }
            public static var archived: Self { Self(rawValue: "archived") }
            public static var challengeType: Self { Self(rawValue: "challengeType") }
            public static var repeatable: Self { Self(rawValue: "repeatable") }
            public static var gameCenterDetail: Self { Self(rawValue: "gameCenterDetail") }
            public static var gameCenterGroup: Self { Self(rawValue: "gameCenterGroup") }
            public static var versions: Self { Self(rawValue: "versions") }
            public static var leaderboard: Self { Self(rawValue: "leaderboard") }
            public static var leaderboardV2: Self { Self(rawValue: "leaderboardV2") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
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
    }
}

extension RelationKey where Group == GameCenterGroupsGetCollection.Parameters.Filter {
    /// filter by id(s) of related 'gameCenterDetails'
    public static var gameCenterDetails: RelationKey<GameCenterGroupsGetCollection.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[gameCenterDetails]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterGroups
    public static var gameCenterGroups: RelationKey<GameCenterGroupsGetCollection.Parameters.Fields, [GameCenterGroupsGetCollection.Parameters.FieldsGameCenterGroups]?> {
        .init(Relation(key: "fields[gameCenterGroups]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterDetails
    public static var gameCenterDetails: RelationKey<GameCenterGroupsGetCollection.Parameters.Fields, [GameCenterGroupsGetCollection.Parameters.FieldsGameCenterDetails]?> {
        .init(Relation(key: "fields[gameCenterDetails]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterLeaderboards
    public static var gameCenterLeaderboards: RelationKey<GameCenterGroupsGetCollection.Parameters.Fields, [GameCenterGroupsGetCollection.Parameters.FieldsGameCenterLeaderboards]?> {
        .init(Relation(key: "fields[gameCenterLeaderboards]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterLeaderboardSets
    public static var gameCenterLeaderboardSets: RelationKey<GameCenterGroupsGetCollection.Parameters.Fields, [GameCenterGroupsGetCollection.Parameters.FieldsGameCenterLeaderboardSets]?> {
        .init(Relation(key: "fields[gameCenterLeaderboardSets]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterAchievements
    public static var gameCenterAchievements: RelationKey<GameCenterGroupsGetCollection.Parameters.Fields, [GameCenterGroupsGetCollection.Parameters.FieldsGameCenterAchievements]?> {
        .init(Relation(key: "fields[gameCenterAchievements]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterActivities
    public static var gameCenterActivities: RelationKey<GameCenterGroupsGetCollection.Parameters.Fields, [GameCenterGroupsGetCollection.Parameters.FieldsGameCenterActivities]?> {
        .init(Relation(key: "fields[gameCenterActivities]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type gameCenterChallenges
    public static var gameCenterChallenges: RelationKey<GameCenterGroupsGetCollection.Parameters.Fields, [GameCenterGroupsGetCollection.Parameters.FieldsGameCenterChallenges]?> {
        .init(Relation(key: "fields[gameCenterChallenges]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGetCollection.Parameters.LimitValue {
    /// maximum number of related gameCenterAchievements returned (when they are included)
    public static var gameCenterAchievements: RelationKey<GameCenterGroupsGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[gameCenterAchievements]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGetCollection.Parameters.LimitValue {
    /// maximum number of related gameCenterAchievementsV2 returned (when they are included)
    public static var gameCenterAchievementsV2: RelationKey<GameCenterGroupsGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[gameCenterAchievementsV2]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGetCollection.Parameters.LimitValue {
    /// maximum number of related gameCenterActivities returned (when they are included)
    public static var gameCenterActivities: RelationKey<GameCenterGroupsGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[gameCenterActivities]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGetCollection.Parameters.LimitValue {
    /// maximum number of related gameCenterChallenges returned (when they are included)
    public static var gameCenterChallenges: RelationKey<GameCenterGroupsGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[gameCenterChallenges]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGetCollection.Parameters.LimitValue {
    /// maximum number of related gameCenterDetails returned (when they are included)
    public static var gameCenterDetails: RelationKey<GameCenterGroupsGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[gameCenterDetails]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGetCollection.Parameters.LimitValue {
    /// maximum number of related gameCenterLeaderboardSets returned (when they are included)
    public static var gameCenterLeaderboardSets: RelationKey<GameCenterGroupsGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[gameCenterLeaderboardSets]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGetCollection.Parameters.LimitValue {
    /// maximum number of related gameCenterLeaderboardSetsV2 returned (when they are included)
    public static var gameCenterLeaderboardSetsV2: RelationKey<GameCenterGroupsGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[gameCenterLeaderboardSetsV2]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGetCollection.Parameters.LimitValue {
    /// maximum number of related gameCenterLeaderboards returned (when they are included)
    public static var gameCenterLeaderboards: RelationKey<GameCenterGroupsGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[gameCenterLeaderboards]"))
    }
}

extension RelationKey where Group == GameCenterGroupsGetCollection.Parameters.LimitValue {
    /// maximum number of related gameCenterLeaderboardsV2 returned (when they are included)
    public static var gameCenterLeaderboardsV2: RelationKey<GameCenterGroupsGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[gameCenterLeaderboardsV2]"))
    }
}
