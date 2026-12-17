import Foundation

public struct CertificateUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension CertificateUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .certificates

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .certificates,
            id: String,
            attributes: Attributes? = nil
        ) {
            self.type = type
            self.id = id
            self.attributes = attributes
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
            case attributes
        }
    }
}

extension CertificateUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case certificates
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var activated: Bool?

        public init(activated: Bool? = nil) {
            self.activated = activated
        }

        private enum CodingKeys: String, CodingKey {
            case activated
        }
    }
}
