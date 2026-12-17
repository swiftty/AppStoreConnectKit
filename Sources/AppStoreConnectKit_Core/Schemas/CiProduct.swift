import Foundation

public struct CiProduct: Hashable, Codable, Sendable {
    public var type: `Type` = .ciProducts

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .ciProducts,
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

extension CiProduct {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case ciProducts
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String?

        public var createdDate: String?

        public var productType: ProductType?

        public init(
            name: String? = nil,
            createdDate: String? = nil,
            productType: ProductType? = nil
        ) {
            self.name = name
            self.createdDate = createdDate
            self.productType = productType
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case createdDate
            case productType
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var app: App?

        public var bundleId: BundleId?

        public var workflows: Workflows?

        public var primaryRepositories: PrimaryRepositories?

        public var additionalRepositories: AdditionalRepositories?

        public var buildRuns: BuildRuns?

        public init(
            app: App? = nil,
            bundleId: BundleId? = nil,
            workflows: Workflows? = nil,
            primaryRepositories: PrimaryRepositories? = nil,
            additionalRepositories: AdditionalRepositories? = nil,
            buildRuns: BuildRuns? = nil
        ) {
            self.app = app
            self.bundleId = bundleId
            self.workflows = workflows
            self.primaryRepositories = primaryRepositories
            self.additionalRepositories = additionalRepositories
            self.buildRuns = buildRuns
        }

        private enum CodingKeys: String, CodingKey {
            case app
            case bundleId
            case workflows
            case primaryRepositories
            case additionalRepositories
            case buildRuns
        }
    }
}

extension CiProduct.Attributes {
    public struct ProductType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var app: Self { Self(rawValue: "APP") }
        public static var framework: Self { Self(rawValue: "FRAMEWORK") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension CiProduct.Relationships {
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

    public struct BundleId: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Workflows: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }

    public struct PrimaryRepositories: Hashable, Codable, Sendable {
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

    public struct AdditionalRepositories: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }

    public struct BuildRuns: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }
}

extension CiProduct.Relationships.App {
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

extension CiProduct.Relationships.App.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}

extension CiProduct.Relationships.BundleId {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .bundleIds

        public var id: String

        public init(
            type: `Type` = .bundleIds,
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

extension CiProduct.Relationships.BundleId.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case bundleIds
    }
}

extension CiProduct.Relationships.PrimaryRepositories {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .scmRepositories

        public var id: String

        public init(
            type: `Type` = .scmRepositories,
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

extension CiProduct.Relationships.PrimaryRepositories.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case scmRepositories
    }
}
