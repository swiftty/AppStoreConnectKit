import Foundation

public struct GameCenterAchievementVersionV2InlineCreate: Hashable, Codable, Sendable {
    public var type: `Type` = .gameCenterAchievementVersions

    public var id: String?

    public var relationships: Relationships?

    public init(
        type: `Type` = .gameCenterAchievementVersions,
        id: String? = nil,
        relationships: Relationships? = nil
    ) {
        self.type = type
        self.id = id
        self.relationships = relationships
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case relationships
    }
}

extension GameCenterAchievementVersionV2InlineCreate {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterAchievementVersions
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var achievement: Achievement?

        public init(achievement: Achievement? = nil) {
            self.achievement = achievement
        }

        private enum CodingKeys: String, CodingKey {
            case achievement
        }
    }
}

extension GameCenterAchievementVersionV2InlineCreate.Relationships {
    public struct Achievement: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension GameCenterAchievementVersionV2InlineCreate.Relationships.Achievement {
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

extension GameCenterAchievementVersionV2InlineCreate.Relationships.Achievement.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterAchievements
    }
}
