import Foundation

public struct AndroidToIosAppMappingDetailUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AndroidToIosAppMappingDetailUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .androidToIosAppMappingDetails

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .androidToIosAppMappingDetails,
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

extension AndroidToIosAppMappingDetailUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case androidToIosAppMappingDetails
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var packageName: String?

        public var appSigningKeyPublicCertificateSha256Fingerprints: [String]?

        public init(
            packageName: String? = nil,
            appSigningKeyPublicCertificateSha256Fingerprints: [String]? = nil
        ) {
            self.packageName = packageName
            self.appSigningKeyPublicCertificateSha256Fingerprints = appSigningKeyPublicCertificateSha256Fingerprints
        }

        private enum CodingKeys: String, CodingKey {
            case packageName
            case appSigningKeyPublicCertificateSha256Fingerprints
        }
    }
}
