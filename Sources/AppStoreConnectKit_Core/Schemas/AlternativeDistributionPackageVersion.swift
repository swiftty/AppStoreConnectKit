import Foundation

public struct AlternativeDistributionPackageVersion: Hashable, Codable, Sendable {
    public var type: `Type` = .alternativeDistributionPackageVersions

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .alternativeDistributionPackageVersions,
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

extension AlternativeDistributionPackageVersion {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case alternativeDistributionPackageVersions
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var url: URL?

        public var urlExpirationDate: String?

        public var version: String?

        public var fileChecksum: String?

        public var state: State?

        public init(
            url: URL? = nil,
            urlExpirationDate: String? = nil,
            version: String? = nil,
            fileChecksum: String? = nil,
            state: State? = nil
        ) {
            self.url = url
            self.urlExpirationDate = urlExpirationDate
            self.version = version
            self.fileChecksum = fileChecksum
            self.state = state
        }

        private enum CodingKeys: String, CodingKey {
            case url
            case urlExpirationDate
            case version
            case fileChecksum
            case state
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var variants: Variants?

        public var deltas: Deltas?

        public var alternativeDistributionPackage: AlternativeDistributionPackage?

        public init(
            variants: Variants? = nil,
            deltas: Deltas? = nil,
            alternativeDistributionPackage: AlternativeDistributionPackage? = nil
        ) {
            self.variants = variants
            self.deltas = deltas
            self.alternativeDistributionPackage = alternativeDistributionPackage
        }

        private enum CodingKeys: String, CodingKey {
            case variants
            case deltas
            case alternativeDistributionPackage
        }
    }
}

extension AlternativeDistributionPackageVersion.Attributes {
    public struct State: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var completed: Self { Self(rawValue: "COMPLETED") }
        public static var replaced: Self { Self(rawValue: "REPLACED") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension AlternativeDistributionPackageVersion.Relationships {
    public struct Variants: Hashable, Codable, Sendable {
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

    public struct Deltas: Hashable, Codable, Sendable {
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

    public struct AlternativeDistributionPackage: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension AlternativeDistributionPackageVersion.Relationships.Variants {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .alternativeDistributionPackageVariants

        public var id: String

        public init(
            type: `Type` = .alternativeDistributionPackageVariants,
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

extension AlternativeDistributionPackageVersion.Relationships.Variants.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case alternativeDistributionPackageVariants
    }
}

extension AlternativeDistributionPackageVersion.Relationships.Deltas {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .alternativeDistributionPackageDeltas

        public var id: String

        public init(
            type: `Type` = .alternativeDistributionPackageDeltas,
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

extension AlternativeDistributionPackageVersion.Relationships.Deltas.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case alternativeDistributionPackageDeltas
    }
}

extension AlternativeDistributionPackageVersion.Relationships.AlternativeDistributionPackage {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .alternativeDistributionPackages

        public var id: String

        public init(
            type: `Type` = .alternativeDistributionPackages,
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

extension AlternativeDistributionPackageVersion.Relationships.AlternativeDistributionPackage.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case alternativeDistributionPackages
    }
}
