import Foundation
import AppStoreConnectKit_Core

public struct GameCenterAchievementLocalizationV2: Hashable, Codable, Sendable {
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

extension GameCenterAchievementLocalizationV2 {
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
        public var version: Version?

        public var image: Image?

        public init(
            version: Version? = nil,
            image: Image? = nil
        ) {
            self.version = version
            self.image = image
        }

        private enum CodingKeys: String, CodingKey {
            case version
            case image
        }
    }
}

extension GameCenterAchievementLocalizationV2.Relationships {
    public struct Version: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Image: Hashable, Codable, Sendable {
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

extension GameCenterAchievementLocalizationV2.Relationships.Version {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterAchievementVersions

        public var id: String

        public init(
            type: `Type` = .gameCenterAchievementVersions,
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

extension GameCenterAchievementLocalizationV2.Relationships.Version.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterAchievementVersions
    }
}

extension GameCenterAchievementLocalizationV2.Relationships.Image {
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

extension GameCenterAchievementLocalizationV2.Relationships.Image.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterAchievementImages
    }
}
