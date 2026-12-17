import Foundation

public struct GameCenterAchievementRelease: Hashable, Codable, Sendable {
    public var type: `Type` = .gameCenterAchievementReleases

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .gameCenterAchievementReleases,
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

extension GameCenterAchievementRelease {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterAchievementReleases
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var live: Bool?

        public init(live: Bool? = nil) {
            self.live = live
        }

        private enum CodingKeys: String, CodingKey {
            case live
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var gameCenterDetail: GameCenterDetail?

        public var gameCenterAchievement: GameCenterAchievement?

        public init(
            gameCenterDetail: GameCenterDetail? = nil,
            gameCenterAchievement: GameCenterAchievement? = nil
        ) {
            self.gameCenterDetail = gameCenterDetail
            self.gameCenterAchievement = gameCenterAchievement
        }

        private enum CodingKeys: String, CodingKey {
            case gameCenterDetail
            case gameCenterAchievement
        }
    }
}

extension GameCenterAchievementRelease.Relationships {
    public struct GameCenterDetail: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct GameCenterAchievement: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension GameCenterAchievementRelease.Relationships.GameCenterDetail {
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

extension GameCenterAchievementRelease.Relationships.GameCenterDetail.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterDetails
    }
}

extension GameCenterAchievementRelease.Relationships.GameCenterAchievement {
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

extension GameCenterAchievementRelease.Relationships.GameCenterAchievement.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterAchievements
    }
}
