import Foundation
import AppStoreConnectKit_Core

public struct GameCenterAchievementLocalization: Hashable, Codable, Sendable {
    public var type: `Type` = .gameCenterAchievementLocalizations

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .gameCenterAchievementLocalizations,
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

extension GameCenterAchievementLocalization {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterAchievementLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var locale: String?

        public var name: String?

        public var beforeEarnedDescription: String?

        public var afterEarnedDescription: String?

        public init(
            locale: String? = nil,
            name: String? = nil,
            beforeEarnedDescription: String? = nil,
            afterEarnedDescription: String? = nil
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
        public var gameCenterAchievement: GameCenterAchievement?

        public var gameCenterAchievementImage: GameCenterAchievementImage?

        public init(
            gameCenterAchievement: GameCenterAchievement? = nil,
            gameCenterAchievementImage: GameCenterAchievementImage? = nil
        ) {
            self.gameCenterAchievement = gameCenterAchievement
            self.gameCenterAchievementImage = gameCenterAchievementImage
        }

        private enum CodingKeys: String, CodingKey {
            case gameCenterAchievement
            case gameCenterAchievementImage
        }
    }
}

extension GameCenterAchievementLocalization.Relationships {
    public struct GameCenterAchievement: Hashable, Codable, Sendable {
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

    public struct GameCenterAchievementImage: Hashable, Codable, Sendable {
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
}

extension GameCenterAchievementLocalization.Relationships.GameCenterAchievement {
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

extension GameCenterAchievementLocalization.Relationships.GameCenterAchievement.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterAchievements
    }
}

extension GameCenterAchievementLocalization.Relationships.GameCenterAchievementImage {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterAchievementImages

        public var id: String

        public init(
            type: `Type` = .gameCenterAchievementImages,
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

extension GameCenterAchievementLocalization.Relationships.GameCenterAchievementImage.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterAchievementImages
    }
}
