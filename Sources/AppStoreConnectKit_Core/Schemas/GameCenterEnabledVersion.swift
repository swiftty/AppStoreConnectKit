import Foundation

public struct GameCenterEnabledVersion: Hashable, Codable, Sendable {
    public var type: `Type` = .gameCenterEnabledVersions

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .gameCenterEnabledVersions,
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

extension GameCenterEnabledVersion {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterEnabledVersions
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var platform: Platform?

        public var versionString: String?

        public var iconAsset: ImageAsset?

        public init(
            platform: Platform? = nil,
            versionString: String? = nil,
            iconAsset: ImageAsset? = nil
        ) {
            self.platform = platform
            self.versionString = versionString
            self.iconAsset = iconAsset
        }

        private enum CodingKeys: String, CodingKey {
            case platform
            case versionString
            case iconAsset
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var compatibleVersions: CompatibleVersions?

        public var app: App?

        public init(
            compatibleVersions: CompatibleVersions? = nil,
            app: App? = nil
        ) {
            self.compatibleVersions = compatibleVersions
            self.app = app
        }

        private enum CodingKeys: String, CodingKey {
            case compatibleVersions
            case app
        }
    }
}

extension GameCenterEnabledVersion.Relationships {
    public struct CompatibleVersions: Hashable, Codable, Sendable {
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

    public struct App: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension GameCenterEnabledVersion.Relationships.CompatibleVersions {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterEnabledVersions

        public var id: String

        public init(
            type: `Type` = .gameCenterEnabledVersions,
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

extension GameCenterEnabledVersion.Relationships.CompatibleVersions.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterEnabledVersions
    }
}

extension GameCenterEnabledVersion.Relationships.App {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .apps

        public var id: String

        public init(
            type: `Type` = .apps,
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

extension GameCenterEnabledVersion.Relationships.App.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}
