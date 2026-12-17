import Foundation

public struct GameCenterActivityLocalizationCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterActivityLocalizationCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterActivityLocalizations

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .gameCenterActivityLocalizations,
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

extension GameCenterActivityLocalizationCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterActivityLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var locale: String

        public var name: String

        public var description: String?

        public init(
            locale: String,
            name: String,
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
        public var version: Version

        public init(version: Version) {
            self.version = version
        }

        private enum CodingKeys: String, CodingKey {
            case version
        }
    }
}

extension GameCenterActivityLocalizationCreateRequest.DataValue.Relationships {
    public struct Version: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension GameCenterActivityLocalizationCreateRequest.DataValue.Relationships.Version {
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

extension GameCenterActivityLocalizationCreateRequest.DataValue.Relationships.Version.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterActivityVersions
    }
}
