import Foundation
import AppStoreConnectKit_Core

public struct AppCategory: Hashable, Codable, Sendable {
    public var type: `Type` = .appCategories

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .appCategories,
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

extension AppCategory {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCategories
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var platforms: [Platform]?

        public init(platforms: [Platform]? = nil) {
            self.platforms = platforms
        }

        private enum CodingKeys: String, CodingKey {
            case platforms
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var subcategories: Subcategories?

        public var parent: Parent?

        public init(
            subcategories: Subcategories? = nil,
            parent: Parent? = nil
        ) {
            self.subcategories = subcategories
            self.parent = parent
        }

        private enum CodingKeys: String, CodingKey {
            case subcategories
            case parent
        }
    }
}

extension AppCategory.Relationships {
    public struct Subcategories: Hashable, Codable, Sendable {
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

    public struct Parent: Hashable, Codable, Sendable {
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

extension AppCategory.Relationships.Subcategories {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appCategories

        public var id: String

        public init(
            type: `Type` = .appCategories,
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

extension AppCategory.Relationships.Subcategories.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCategories
    }
}

extension AppCategory.Relationships.Parent {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appCategories

        public var id: String

        public init(
            type: `Type` = .appCategories,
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

extension AppCategory.Relationships.Parent.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCategories
    }
}
