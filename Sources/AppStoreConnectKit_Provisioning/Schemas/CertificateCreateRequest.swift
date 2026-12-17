import Foundation

public struct CertificateCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension CertificateCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .certificates

        public var attributes: Attributes

        public var relationships: Relationships?

        public init(
            type: `Type` = .certificates,
            attributes: Attributes,
            relationships: Relationships? = nil
        ) {
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case attributes
            case relationships
        }
    }
}

extension CertificateCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case certificates
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var csrContent: String

        public var certificateType: CertificateType

        public init(
            csrContent: String,
            certificateType: CertificateType
        ) {
            self.csrContent = csrContent
            self.certificateType = certificateType
        }

        private enum CodingKeys: String, CodingKey {
            case csrContent
            case certificateType
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var merchantId: MerchantId?

        public var passTypeId: PassTypeId?

        public init(
            merchantId: MerchantId? = nil,
            passTypeId: PassTypeId? = nil
        ) {
            self.merchantId = merchantId
            self.passTypeId = passTypeId
        }

        private enum CodingKeys: String, CodingKey {
            case merchantId
            case passTypeId
        }
    }
}

extension CertificateCreateRequest.DataValue.Relationships {
    public struct MerchantId: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct PassTypeId: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension CertificateCreateRequest.DataValue.Relationships.MerchantId {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .merchantIds

        public var id: String

        public init(
            type: `Type` = .merchantIds,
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

extension CertificateCreateRequest.DataValue.Relationships.MerchantId.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case merchantIds
    }
}

extension CertificateCreateRequest.DataValue.Relationships.PassTypeId {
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

extension CertificateCreateRequest.DataValue.Relationships.PassTypeId.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case passTypeIds
    }
}
