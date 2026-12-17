import Foundation

public struct AlternativeDistributionPackage: Hashable, Codable, Sendable {
    public var type: `Type` = .alternativeDistributionPackages

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .alternativeDistributionPackages,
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

extension AlternativeDistributionPackage {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case alternativeDistributionPackages
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var sourceFileChecksum: Checksums?

        public init(sourceFileChecksum: Checksums? = nil) {
            self.sourceFileChecksum = sourceFileChecksum
        }

        private enum CodingKeys: String, CodingKey {
            case sourceFileChecksum
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var versions: Versions?

        public init(versions: Versions? = nil) {
            self.versions = versions
        }

        private enum CodingKeys: String, CodingKey {
            case versions
        }
    }
}

extension AlternativeDistributionPackage.Relationships {
    public struct Versions: Hashable, Codable, Sendable {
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

extension AlternativeDistributionPackage.Relationships.Versions {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .alternativeDistributionPackageVersions

        public var id: String

        public init(
            type: `Type` = .alternativeDistributionPackageVersions,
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

extension AlternativeDistributionPackage.Relationships.Versions.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case alternativeDistributionPackageVersions
    }
}
