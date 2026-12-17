import Foundation
import AppStoreConnectKit_Core

public struct MerchantId: Hashable, Codable, Sendable {
    public var type: `Type` = .merchantIds

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .merchantIds,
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

extension MerchantId {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case merchantIds
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String?

        public var identifier: String?

        public init(
            name: String? = nil,
            identifier: String? = nil
        ) {
            self.name = name
            self.identifier = identifier
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case identifier
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var certificates: Certificates?

        public init(certificates: Certificates? = nil) {
            self.certificates = certificates
        }

        private enum CodingKeys: String, CodingKey {
            case certificates
        }
    }
}

extension MerchantId.Relationships {
    public struct Certificates: Hashable, Codable, Sendable {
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

extension MerchantId.Relationships.Certificates {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .certificates

        public var id: String

        public init(
            type: `Type` = .certificates,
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

extension MerchantId.Relationships.Certificates.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case certificates
    }
}
