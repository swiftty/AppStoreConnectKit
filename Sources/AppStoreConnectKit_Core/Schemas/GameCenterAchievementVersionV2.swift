import Foundation

public struct GameCenterAchievementVersionV2: Hashable, Codable, Sendable {
    public var type: `Type` = .gameCenterAchievementVersions

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .gameCenterAchievementVersions,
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

extension GameCenterAchievementVersionV2 {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterAchievementVersions
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var version: Int?

        public var state: GameCenterVersionState?

        public init(
            version: Int? = nil,
            state: GameCenterVersionState? = nil
        ) {
            self.version = version
            self.state = state
        }

        private enum CodingKeys: String, CodingKey {
            case version
            case state
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var achievement: Achievement?

        public var localizations: Localizations?

        public init(
            achievement: Achievement? = nil,
            localizations: Localizations? = nil
        ) {
            self.achievement = achievement
            self.localizations = localizations
        }

        private enum CodingKeys: String, CodingKey {
            case achievement
            case localizations
        }
    }
}

extension GameCenterAchievementVersionV2.Relationships {
    public struct Achievement: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Localizations: Hashable, Codable, Sendable {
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

extension GameCenterAchievementVersionV2.Relationships.Achievement {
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

extension GameCenterAchievementVersionV2.Relationships.Achievement.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterAchievements
    }
}

extension GameCenterAchievementVersionV2.Relationships.Localizations {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterAchievementLocalizations

        public var id: String

        public init(
            type: `Type` = .gameCenterAchievementLocalizations,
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

extension GameCenterAchievementVersionV2.Relationships.Localizations.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterAchievementLocalizations
    }
}
