import Foundation

public struct GameCenterDetail: Hashable, Codable, Sendable {
    public var type: `Type` = .gameCenterDetails

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .gameCenterDetails,
        id: String,
        attributes: Attributes? = nil,
        relationships: Relationships? = nil,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.attributes = attributes
        self.relationships = relationships
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case attributes
        case relationships
        case links
    }
}

extension GameCenterDetail {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterDetails
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var arcadeEnabled: Bool?

        @available(*, deprecated)
        public var challengeEnabled: Bool?

        public init(
            arcadeEnabled: Bool? = nil,
            challengeEnabled: Bool? = nil
        ) {
            self.arcadeEnabled = arcadeEnabled
            self.challengeEnabled = challengeEnabled
        }

        private enum CodingKeys: String, CodingKey {
            case arcadeEnabled
            case challengeEnabled
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var app: App?

        public var gameCenterAppVersions: GameCenterAppVersions?

        public var gameCenterGroup: GameCenterGroup?

        @available(*, deprecated)
        public var gameCenterLeaderboards: GameCenterLeaderboards?

        public var gameCenterLeaderboardsV2: GameCenterLeaderboardsV2?

        @available(*, deprecated)
        public var gameCenterLeaderboardSets: GameCenterLeaderboardSets?

        public var gameCenterLeaderboardSetsV2: GameCenterLeaderboardSetsV2?

        @available(*, deprecated)
        public var gameCenterAchievements: GameCenterAchievements?

        public var gameCenterAchievementsV2: GameCenterAchievementsV2?

        public var gameCenterActivities: GameCenterActivities?

        public var gameCenterChallenges: GameCenterChallenges?

        @available(*, deprecated)
        public var defaultLeaderboard: DefaultLeaderboard?

        public var defaultLeaderboardV2: DefaultLeaderboardV2?

        @available(*, deprecated)
        public var defaultGroupLeaderboard: DefaultGroupLeaderboard?

        public var defaultGroupLeaderboardV2: DefaultGroupLeaderboardV2?

        @available(*, deprecated)
        public var achievementReleases: AchievementReleases?

        @available(*, deprecated)
        public var activityReleases: ActivityReleases?

        @available(*, deprecated)
        public var challengeReleases: ChallengeReleases?

        @available(*, deprecated)
        public var leaderboardReleases: LeaderboardReleases?

        @available(*, deprecated)
        public var leaderboardSetReleases: LeaderboardSetReleases?

        public var blockedPlayers: BlockedPlayers?

        public var challengesMinimumPlatformVersions: ChallengesMinimumPlatformVersions?

        public init(
            app: App? = nil,
            gameCenterAppVersions: GameCenterAppVersions? = nil,
            gameCenterGroup: GameCenterGroup? = nil,
            gameCenterLeaderboards: GameCenterLeaderboards? = nil,
            gameCenterLeaderboardsV2: GameCenterLeaderboardsV2? = nil,
            gameCenterLeaderboardSets: GameCenterLeaderboardSets? = nil,
            gameCenterLeaderboardSetsV2: GameCenterLeaderboardSetsV2? = nil,
            gameCenterAchievements: GameCenterAchievements? = nil,
            gameCenterAchievementsV2: GameCenterAchievementsV2? = nil,
            gameCenterActivities: GameCenterActivities? = nil,
            gameCenterChallenges: GameCenterChallenges? = nil,
            defaultLeaderboard: DefaultLeaderboard? = nil,
            defaultLeaderboardV2: DefaultLeaderboardV2? = nil,
            defaultGroupLeaderboard: DefaultGroupLeaderboard? = nil,
            defaultGroupLeaderboardV2: DefaultGroupLeaderboardV2? = nil,
            achievementReleases: AchievementReleases? = nil,
            activityReleases: ActivityReleases? = nil,
            challengeReleases: ChallengeReleases? = nil,
            leaderboardReleases: LeaderboardReleases? = nil,
            leaderboardSetReleases: LeaderboardSetReleases? = nil,
            blockedPlayers: BlockedPlayers? = nil,
            challengesMinimumPlatformVersions: ChallengesMinimumPlatformVersions? = nil
        ) {
            self.app = app
            self.gameCenterAppVersions = gameCenterAppVersions
            self.gameCenterGroup = gameCenterGroup
            self.gameCenterLeaderboards = gameCenterLeaderboards
            self.gameCenterLeaderboardsV2 = gameCenterLeaderboardsV2
            self.gameCenterLeaderboardSets = gameCenterLeaderboardSets
            self.gameCenterLeaderboardSetsV2 = gameCenterLeaderboardSetsV2
            self.gameCenterAchievements = gameCenterAchievements
            self.gameCenterAchievementsV2 = gameCenterAchievementsV2
            self.gameCenterActivities = gameCenterActivities
            self.gameCenterChallenges = gameCenterChallenges
            self.defaultLeaderboard = defaultLeaderboard
            self.defaultLeaderboardV2 = defaultLeaderboardV2
            self.defaultGroupLeaderboard = defaultGroupLeaderboard
            self.defaultGroupLeaderboardV2 = defaultGroupLeaderboardV2
            self.achievementReleases = achievementReleases
            self.activityReleases = activityReleases
            self.challengeReleases = challengeReleases
            self.leaderboardReleases = leaderboardReleases
            self.leaderboardSetReleases = leaderboardSetReleases
            self.blockedPlayers = blockedPlayers
            self.challengesMinimumPlatformVersions = challengesMinimumPlatformVersions
        }

        private enum CodingKeys: String, CodingKey {
            case app
            case gameCenterAppVersions
            case gameCenterGroup
            case gameCenterLeaderboards
            case gameCenterLeaderboardsV2
            case gameCenterLeaderboardSets
            case gameCenterLeaderboardSetsV2
            case gameCenterAchievements
            case gameCenterAchievementsV2
            case gameCenterActivities
            case gameCenterChallenges
            case defaultLeaderboard
            case defaultLeaderboardV2
            case defaultGroupLeaderboard
            case defaultGroupLeaderboardV2
            case achievementReleases
            case activityReleases
            case challengeReleases
            case leaderboardReleases
            case leaderboardSetReleases
            case blockedPlayers
            case challengesMinimumPlatformVersions
        }
    }
}

extension GameCenterDetail.Relationships {
    public struct App: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct GameCenterAppVersions: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct GameCenterGroup: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var data: DataValue?

        public init(
            links: RelationshipLinks? = nil,
            data: DataValue? = nil
        ) {
            self.links = links
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case data
        }
    }

    public struct GameCenterLeaderboards: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct GameCenterLeaderboardsV2: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct GameCenterLeaderboardSets: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct GameCenterLeaderboardSetsV2: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct GameCenterAchievements: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct GameCenterAchievementsV2: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct GameCenterActivities: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct GameCenterChallenges: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct DefaultLeaderboard: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct DefaultLeaderboardV2: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct DefaultGroupLeaderboard: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct DefaultGroupLeaderboardV2: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct AchievementReleases: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct ActivityReleases: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct ChallengeReleases: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct LeaderboardReleases: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct LeaderboardSetReleases: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct BlockedPlayers: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }

    public struct ChallengesMinimumPlatformVersions: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }
}

extension GameCenterDetail.Relationships.App {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .apps

        public var id: String

        public init(
            type: `Type` = .apps,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension GameCenterDetail.Relationships.App.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}

extension GameCenterDetail.Relationships.GameCenterAppVersions {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterAppVersions

        public var id: String

        public init(
            type: `Type` = .gameCenterAppVersions,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension GameCenterDetail.Relationships.GameCenterAppVersions.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterAppVersions
    }
}

extension GameCenterDetail.Relationships.GameCenterGroup {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterGroups

        public var id: String

        public init(
            type: `Type` = .gameCenterGroups,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension GameCenterDetail.Relationships.GameCenterGroup.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterGroups
    }
}

extension GameCenterDetail.Relationships.GameCenterLeaderboards {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboards

        public var id: String

        public init(
            type: `Type` = .gameCenterLeaderboards,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension GameCenterDetail.Relationships.GameCenterLeaderboards.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboards
    }
}

extension GameCenterDetail.Relationships.GameCenterLeaderboardsV2 {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboards

        public var id: String

        public init(
            type: `Type` = .gameCenterLeaderboards,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension GameCenterDetail.Relationships.GameCenterLeaderboardsV2.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboards
    }
}

extension GameCenterDetail.Relationships.GameCenterLeaderboardSets {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboardSets

        public var id: String

        public init(
            type: `Type` = .gameCenterLeaderboardSets,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension GameCenterDetail.Relationships.GameCenterLeaderboardSets.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardSets
    }
}

extension GameCenterDetail.Relationships.GameCenterLeaderboardSetsV2 {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboardSets

        public var id: String

        public init(
            type: `Type` = .gameCenterLeaderboardSets,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension GameCenterDetail.Relationships.GameCenterLeaderboardSetsV2.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardSets
    }
}

extension GameCenterDetail.Relationships.GameCenterAchievements {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterAchievements

        public var id: String

        public init(
            type: `Type` = .gameCenterAchievements,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension GameCenterDetail.Relationships.GameCenterAchievements.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterAchievements
    }
}

extension GameCenterDetail.Relationships.GameCenterAchievementsV2 {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterAchievements

        public var id: String

        public init(
            type: `Type` = .gameCenterAchievements,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension GameCenterDetail.Relationships.GameCenterAchievementsV2.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterAchievements
    }
}

extension GameCenterDetail.Relationships.GameCenterActivities {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterActivities

        public var id: String

        public init(
            type: `Type` = .gameCenterActivities,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension GameCenterDetail.Relationships.GameCenterActivities.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterActivities
    }
}

extension GameCenterDetail.Relationships.GameCenterChallenges {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterChallenges

        public var id: String

        public init(
            type: `Type` = .gameCenterChallenges,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension GameCenterDetail.Relationships.GameCenterChallenges.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterChallenges
    }
}

extension GameCenterDetail.Relationships.DefaultLeaderboard {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboards

        public var id: String

        public init(
            type: `Type` = .gameCenterLeaderboards,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension GameCenterDetail.Relationships.DefaultLeaderboard.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboards
    }
}

extension GameCenterDetail.Relationships.DefaultLeaderboardV2 {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboards

        public var id: String

        public init(
            type: `Type` = .gameCenterLeaderboards,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension GameCenterDetail.Relationships.DefaultLeaderboardV2.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboards
    }
}

extension GameCenterDetail.Relationships.DefaultGroupLeaderboard {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboards

        public var id: String

        public init(
            type: `Type` = .gameCenterLeaderboards,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension GameCenterDetail.Relationships.DefaultGroupLeaderboard.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboards
    }
}

extension GameCenterDetail.Relationships.DefaultGroupLeaderboardV2 {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboards

        public var id: String

        public init(
            type: `Type` = .gameCenterLeaderboards,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension GameCenterDetail.Relationships.DefaultGroupLeaderboardV2.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboards
    }
}

extension GameCenterDetail.Relationships.AchievementReleases {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterAchievementReleases

        public var id: String

        public init(
            type: `Type` = .gameCenterAchievementReleases,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension GameCenterDetail.Relationships.AchievementReleases.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterAchievementReleases
    }
}

extension GameCenterDetail.Relationships.ActivityReleases {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterActivityVersionReleases

        public var id: String

        public init(
            type: `Type` = .gameCenterActivityVersionReleases,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension GameCenterDetail.Relationships.ActivityReleases.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterActivityVersionReleases
    }
}

extension GameCenterDetail.Relationships.ChallengeReleases {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterChallengeVersionReleases

        public var id: String

        public init(
            type: `Type` = .gameCenterChallengeVersionReleases,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension GameCenterDetail.Relationships.ChallengeReleases.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterChallengeVersionReleases
    }
}

extension GameCenterDetail.Relationships.LeaderboardReleases {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboardReleases

        public var id: String

        public init(
            type: `Type` = .gameCenterLeaderboardReleases,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension GameCenterDetail.Relationships.LeaderboardReleases.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardReleases
    }
}

extension GameCenterDetail.Relationships.LeaderboardSetReleases {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboardSetReleases

        public var id: String

        public init(
            type: `Type` = .gameCenterLeaderboardSetReleases,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension GameCenterDetail.Relationships.LeaderboardSetReleases.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardSetReleases
    }
}

extension GameCenterDetail.Relationships.ChallengesMinimumPlatformVersions {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appStoreVersions

        public var id: String

        public init(
            type: `Type` = .appStoreVersions,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension GameCenterDetail.Relationships.ChallengesMinimumPlatformVersions.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersions
    }
}
