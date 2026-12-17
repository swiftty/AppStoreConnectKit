import Foundation
import AppStoreConnectKit_Core

public struct Certificate: Hashable, Codable, Sendable {
    public var type: `Type` = .certificates

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .certificates,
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

extension Certificate {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case certificates
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String?

        public var certificateType: CertificateType?

        public var displayName: String?

        public var serialNumber: String?

        public var platform: BundleIdPlatform?

        public var expirationDate: String?

        public var certificateContent: String?

        public var activated: Bool?

        public init(
            name: String? = nil,
            certificateType: CertificateType? = nil,
            displayName: String? = nil,
            serialNumber: String? = nil,
            platform: BundleIdPlatform? = nil,
            expirationDate: String? = nil,
            certificateContent: String? = nil,
            activated: Bool? = nil
        ) {
            self.name = name
            self.certificateType = certificateType
            self.displayName = displayName
            self.serialNumber = serialNumber
            self.platform = platform
            self.expirationDate = expirationDate
            self.certificateContent = certificateContent
            self.activated = activated
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case certificateType
            case displayName
            case serialNumber
            case platform
            case expirationDate
            case certificateContent
            case activated
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var passTypeId: PassTypeId?

        public init(passTypeId: PassTypeId? = nil) {
            self.passTypeId = passTypeId
        }

        private enum CodingKeys: String, CodingKey {
            case passTypeId
        }
    }
}

extension Certificate.Relationships {
    public struct PassTypeId: Hashable, Codable, Sendable {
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

extension Certificate.Relationships.PassTypeId {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .passTypeIds

        public var id: String

        public init(
            type: `Type` = .passTypeIds,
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

extension Certificate.Relationships.PassTypeId.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case passTypeIds
    }
}
