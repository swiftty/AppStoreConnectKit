import Foundation

public struct GameCenterAchievementVersionV2CreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterAchievementVersionV2CreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterAchievementVersions

        public var relationships: Relationships

        public init(
            type: `Type` = .gameCenterAchievementVersions,
            relationships: Relationships
        ) {
            self.type = type
            self.relationships = relationships
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case relationships
        }
    }
}

extension GameCenterAchievementVersionV2CreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterAchievementVersions
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var achievement: Achievement

        public init(achievement: Achievement) {
            self.achievement = achievement
        }

        private enum CodingKeys: String, CodingKey {
            case achievement
        }
    }
}

extension GameCenterAchievementVersionV2CreateRequest.DataValue.Relationships {
    public struct Achievement: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension GameCenterAchievementVersionV2CreateRequest.DataValue.Relationships.Achievement {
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

extension GameCenterAchievementVersionV2CreateRequest.DataValue.Relationships.Achievement.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterAchievements
    }
}
