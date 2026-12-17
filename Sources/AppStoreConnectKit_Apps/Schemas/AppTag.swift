import Foundation
import AppStoreConnectKit_Core

public struct AppTag: Hashable, Codable, Sendable {
    public var type: `Type` = .appTags

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .appTags,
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

extension AppTag {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appTags
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String?

        public var visibleInAppStore: Bool?

        public init(
            name: String? = nil,
            visibleInAppStore: Bool? = nil
        ) {
            self.name = name
            self.visibleInAppStore = visibleInAppStore
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case visibleInAppStore
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var territories: Territories?

        public init(territories: Territories? = nil) {
            self.territories = territories
        }

        private enum CodingKeys: String, CodingKey {
            case territories
        }
    }
}

extension AppTag.Relationships {
    public struct Territories: Hashable, Codable, Sendable {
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

extension AppTag.Relationships.Territories {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .territories

        public var id: String

        public init(
            type: `Type` = .territories,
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

extension AppTag.Relationships.Territories.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case territories
    }
}
