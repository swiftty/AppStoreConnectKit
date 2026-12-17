import Foundation
import AppStoreConnectKit_Core

public struct GameCenterChallengeLocalization: Hashable, Codable, Sendable {
    public var type: `Type` = .gameCenterChallengeLocalizations

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .gameCenterChallengeLocalizations,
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

extension GameCenterChallengeLocalization {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterChallengeLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var locale: String?

        public var name: String?

        public var description: String?

        public init(
            locale: String? = nil,
            name: String? = nil,
            description: String? = nil
        ) {
            self.locale = locale
            self.name = name
            self.description = description
        }

        private enum CodingKeys: String, CodingKey {
            case locale
            case name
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

extension GameCenterChallengeLocalization.Relationships {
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

extension GameCenterChallengeLocalization.Relationships.Version {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterChallengeVersions

        public var id: String

        public init(
            type: `Type` = .gameCenterChallengeVersions,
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

extension GameCenterChallengeLocalization.Relationships.Version.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterChallengeVersions
    }
}

extension GameCenterChallengeLocalization.Relationships.Image {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterChallengeImages

        public var id: String

        public init(
            type: `Type` = .gameCenterChallengeImages,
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

extension GameCenterChallengeLocalization.Relationships.Image.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterChallengeImages
    }
}
