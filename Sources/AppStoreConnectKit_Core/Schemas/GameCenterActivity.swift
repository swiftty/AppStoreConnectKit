import Foundation

public struct GameCenterActivity: Hashable, Codable, Sendable {
    public var type: `Type` = .gameCenterActivities

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .gameCenterActivities,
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

extension GameCenterActivity {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterActivities
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var referenceName: String?

        public var vendorIdentifier: String?

        public var playStyle: PlayStyle?

        public var minimumPlayersCount: Int?

        public var maximumPlayersCount: Int?

        public var supportsPartyCode: Bool?

        public var archived: Bool?

        public var properties: StringToStringMap?

        public init(
            referenceName: String? = nil,
            vendorIdentifier: String? = nil,
            playStyle: PlayStyle? = nil,
            minimumPlayersCount: Int? = nil,
            maximumPlayersCount: Int? = nil,
            supportsPartyCode: Bool? = nil,
            archived: Bool? = nil,
            properties: StringToStringMap? = nil
        ) {
            self.referenceName = referenceName
            self.vendorIdentifier = vendorIdentifier
            self.playStyle = playStyle
            self.minimumPlayersCount = minimumPlayersCount
            self.maximumPlayersCount = maximumPlayersCount
            self.supportsPartyCode = supportsPartyCode
            self.archived = archived
            self.properties = properties
        }

        private enum CodingKeys: String, CodingKey {
            case referenceName
            case vendorIdentifier
            case playStyle
            case minimumPlayersCount
            case maximumPlayersCount
            case supportsPartyCode
            case archived
            case properties
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var gameCenterDetail: GameCenterDetail?

        public var gameCenterGroup: GameCenterGroup?

        @available(*, deprecated)
        public var achievements: Achievements?

        public var achievementsV2: AchievementsV2?

        @available(*, deprecated)
        public var leaderboards: Leaderboards?

        public var leaderboardsV2: LeaderboardsV2?

        public var versions: Versions?

        public init(
            gameCenterDetail: GameCenterDetail? = nil,
            gameCenterGroup: GameCenterGroup? = nil,
            achievements: Achievements? = nil,
            achievementsV2: AchievementsV2? = nil,
            leaderboards: Leaderboards? = nil,
            leaderboardsV2: LeaderboardsV2? = nil,
            versions: Versions? = nil
        ) {
            self.gameCenterDetail = gameCenterDetail
            self.gameCenterGroup = gameCenterGroup
            self.achievements = achievements
            self.achievementsV2 = achievementsV2
            self.leaderboards = leaderboards
            self.leaderboardsV2 = leaderboardsV2
            self.versions = versions
        }

        private enum CodingKeys: String, CodingKey {
            case gameCenterDetail
            case gameCenterGroup
            case achievements
            case achievementsV2
            case leaderboards
            case leaderboardsV2
            case versions
        }
    }
}

extension GameCenterActivity.Attributes {
    public struct PlayStyle: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var asynchronous: Self { Self(rawValue: "ASYNCHRONOUS") }
        public static var synchronous: Self { Self(rawValue: "SYNCHRONOUS") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension GameCenterActivity.Relationships {
    public struct GameCenterDetail: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct GameCenterGroup: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Achievements: Hashable, Codable, Sendable {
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

    public struct AchievementsV2: Hashable, Codable, Sendable {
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

    public struct Leaderboards: Hashable, Codable, Sendable {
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

    public struct LeaderboardsV2: Hashable, Codable, Sendable {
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

    public struct Versions: Hashable, Codable, Sendable {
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

extension GameCenterActivity.Relationships.GameCenterDetail {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterDetails

        public var id: String

        public init(
            type: `Type` = .gameCenterDetails,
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

extension GameCenterActivity.Relationships.GameCenterDetail.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterDetails
    }
}

extension GameCenterActivity.Relationships.GameCenterGroup {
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

extension GameCenterActivity.Relationships.GameCenterGroup.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterGroups
    }
}

extension GameCenterActivity.Relationships.Achievements {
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

extension GameCenterActivity.Relationships.Achievements.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterAchievements
    }
}

extension GameCenterActivity.Relationships.AchievementsV2 {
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

extension GameCenterActivity.Relationships.AchievementsV2.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterAchievements
    }
}

extension GameCenterActivity.Relationships.Leaderboards {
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

extension GameCenterActivity.Relationships.Leaderboards.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboards
    }
}

extension GameCenterActivity.Relationships.LeaderboardsV2 {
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

extension GameCenterActivity.Relationships.LeaderboardsV2.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboards
    }
}

extension GameCenterActivity.Relationships.Versions {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterActivityVersions

        public var id: String

        public init(
            type: `Type` = .gameCenterActivityVersions,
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

extension GameCenterActivity.Relationships.Versions.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterActivityVersions
    }
}
