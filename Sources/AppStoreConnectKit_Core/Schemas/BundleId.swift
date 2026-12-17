import Foundation

public struct BundleId: Hashable, Codable, Sendable {
    public var type: `Type` = .bundleIds

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .bundleIds,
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

extension BundleId {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case bundleIds
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String?

        public var platform: BundleIdPlatform?

        public var identifier: String?

        public var seedId: String?

        public init(
            name: String? = nil,
            platform: BundleIdPlatform? = nil,
            identifier: String? = nil,
            seedId: String? = nil
        ) {
            self.name = name
            self.platform = platform
            self.identifier = identifier
            self.seedId = seedId
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case platform
            case identifier
            case seedId
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var profiles: Profiles?

        public var bundleIdCapabilities: BundleIdCapabilities?

        public var app: App?

        public init(
            profiles: Profiles? = nil,
            bundleIdCapabilities: BundleIdCapabilities? = nil,
            app: App? = nil
        ) {
            self.profiles = profiles
            self.bundleIdCapabilities = bundleIdCapabilities
            self.app = app
        }

        private enum CodingKeys: String, CodingKey {
            case profiles
            case bundleIdCapabilities
            case app
        }
    }
}

extension BundleId.Relationships {
    public struct Profiles: Hashable, Codable, Sendable {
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

    public struct BundleIdCapabilities: Hashable, Codable, Sendable {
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

extension BundleId.Relationships.Profiles {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .profiles

        public var id: String

        public init(
            type: `Type` = .profiles,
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

extension BundleId.Relationships.Profiles.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case profiles
    }
}

extension BundleId.Relationships.BundleIdCapabilities {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .bundleIdCapabilities

        public var id: String

        public init(
            type: `Type` = .bundleIdCapabilities,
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

extension BundleId.Relationships.BundleIdCapabilities.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case bundleIdCapabilities
    }
}

extension BundleId.Relationships.App {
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

extension BundleId.Relationships.App.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}
