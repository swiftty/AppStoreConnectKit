import Foundation

public struct GameCenterAchievementLocalizationCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterAchievementLocalizationCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterAchievementLocalizations

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .gameCenterAchievementLocalizations,
            attributes: Attributes,
            relationships: Relationships
        ) {
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case attributes
            case relationships
        }
    }
}

extension GameCenterAchievementLocalizationCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterAchievementLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var locale: String

        public var name: String

        public var beforeEarnedDescription: String

        public var afterEarnedDescription: String

        public init(
            locale: String,
            name: String,
            beforeEarnedDescription: String,
            afterEarnedDescription: String
        ) {
            self.locale = locale
            self.name = name
            self.beforeEarnedDescription = beforeEarnedDescription
            self.afterEarnedDescription = afterEarnedDescription
        }

        private enum CodingKeys: String, CodingKey {
            case locale
            case name
            case beforeEarnedDescription
            case afterEarnedDescription
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var gameCenterAchievement: GameCenterAchievement

        public init(gameCenterAchievement: GameCenterAchievement) {
            self.gameCenterAchievement = gameCenterAchievement
        }

        private enum CodingKeys: String, CodingKey {
            case gameCenterAchievement
        }
    }
}

extension GameCenterAchievementLocalizationCreateRequest.DataValue.Relationships {
    public struct GameCenterAchievement: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension GameCenterAchievementLocalizationCreateRequest.DataValue.Relationships.GameCenterAchievement {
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

extension GameCenterAchievementLocalizationCreateRequest.DataValue.Relationships.GameCenterAchievement.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterAchievements
    }
}
