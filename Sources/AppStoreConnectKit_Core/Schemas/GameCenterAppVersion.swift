import Foundation

public struct GameCenterAppVersion: Hashable, Codable, Sendable {
    public var type: `Type` = .gameCenterAppVersions

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .gameCenterAppVersions,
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

extension GameCenterAppVersion {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterAppVersions
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }

        private enum CodingKeys: String, CodingKey {
            case enabled
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var compatibilityVersions: CompatibilityVersions?

        public var appStoreVersion: AppStoreVersion?

        public init(
            compatibilityVersions: CompatibilityVersions? = nil,
            appStoreVersion: AppStoreVersion? = nil
        ) {
            self.compatibilityVersions = compatibilityVersions
            self.appStoreVersion = appStoreVersion
        }

        private enum CodingKeys: String, CodingKey {
            case compatibilityVersions
            case appStoreVersion
        }
    }
}

extension GameCenterAppVersion.Relationships {
    public struct CompatibilityVersions: Hashable, Codable, Sendable {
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

    public struct AppStoreVersion: Hashable, Codable, Sendable {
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

extension GameCenterAppVersion.Relationships.CompatibilityVersions {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterAppVersions

        public var id: String

        public init(
            type: `Type` = .gameCenterAppVersions,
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

extension GameCenterAppVersion.Relationships.CompatibilityVersions.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterAppVersions
    }
}

extension GameCenterAppVersion.Relationships.AppStoreVersion {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appStoreVersions

        public var id: String

        public init(
            type: `Type` = .appStoreVersions,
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

extension GameCenterAppVersion.Relationships.AppStoreVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersions
    }
}
