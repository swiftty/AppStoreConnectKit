import Foundation

public struct AndroidToIosAppMappingDetail: Hashable, Codable, Sendable {
    public var type: `Type` = .androidToIosAppMappingDetails

    public var id: String

    public var attributes: Attributes?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .androidToIosAppMappingDetails,
        id: String,
        attributes: Attributes? = nil,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.attributes = attributes
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case attributes
        case links
    }
}

extension AndroidToIosAppMappingDetail {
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
