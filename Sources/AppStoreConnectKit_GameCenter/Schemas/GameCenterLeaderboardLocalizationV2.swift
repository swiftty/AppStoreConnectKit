import Foundation
import AppStoreConnectKit_Core

public struct GameCenterLeaderboardLocalizationV2: Hashable, Codable, Sendable {
    public var type: `Type` = .gameCenterLeaderboardLocalizations

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .gameCenterLeaderboardLocalizations,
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

extension GameCenterLeaderboardLocalizationV2 {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var locale: String?

        public var name: String?

        public var formatterOverride: GameCenterLeaderboardFormatter?

        public var formatterSuffix: String?

        public var formatterSuffixSingular: String?

        public var description: String?

        public init(
            locale: String? = nil,
            name: String? = nil,
            formatterOverride: GameCenterLeaderboardFormatter? = nil,
            formatterSuffix: String? = nil,
            formatterSuffixSingular: String? = nil,
            description: String? = nil
        ) {
            self.locale = locale
            self.name = name
            self.formatterOverride = formatterOverride
            self.formatterSuffix = formatterSuffix
            self.formatterSuffixSingular = formatterSuffixSingular
            self.description = description
        }

        private enum CodingKeys: String, CodingKey {
            case locale
            case name
            case formatterOverride
            case formatterSuffix
            case formatterSuffixSingular
            case description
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

extension GameCenterLeaderboardLocalizationV2.Relationships {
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

extension GameCenterLeaderboardLocalizationV2.Relationships.Version {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboardVersions

        public var id: String

        public init(
            type: `Type` = .gameCenterLeaderboardVersions,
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

extension GameCenterLeaderboardLocalizationV2.Relationships.Version.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardVersions
    }
}

extension GameCenterLeaderboardLocalizationV2.Relationships.Image {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboardImages

        public var id: String

        public init(
            type: `Type` = .gameCenterLeaderboardImages,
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

extension GameCenterLeaderboardLocalizationV2.Relationships.Image.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardImages
    }
}
