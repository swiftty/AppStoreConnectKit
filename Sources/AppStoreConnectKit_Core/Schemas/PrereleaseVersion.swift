import Foundation

public struct PrereleaseVersion: Hashable, Codable, Sendable {
    public var type: `Type` = .preReleaseVersions

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .preReleaseVersions,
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

extension PrereleaseVersion {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case preReleaseVersions
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var version: String?

        public var platform: Platform?

        public init(
            version: String? = nil,
            platform: Platform? = nil
        ) {
            self.version = version
            self.platform = platform
        }

        private enum CodingKeys: String, CodingKey {
            case version
            case platform
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var builds: Builds?

        public var app: App?

        public init(
            builds: Builds? = nil,
            app: App? = nil
        ) {
            self.builds = builds
            self.app = app
        }

        private enum CodingKeys: String, CodingKey {
            case builds
            case app
        }
    }
}

extension PrereleaseVersion.Relationships {
    public struct Builds: Hashable, Codable, Sendable {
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

extension PrereleaseVersion.Relationships.Builds {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .builds

        public var id: String

        public init(
            type: `Type` = .builds,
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

extension PrereleaseVersion.Relationships.Builds.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case builds
    }
}

extension PrereleaseVersion.Relationships.App {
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

extension PrereleaseVersion.Relationships.App.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}
