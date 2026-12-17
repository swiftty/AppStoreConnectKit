import Foundation
import AppStoreConnectKit_Core

public struct AlternativeDistributionPackageDelta: Hashable, Codable, Sendable {
    public var type: `Type` = .alternativeDistributionPackageDeltas

    public var id: String

    public var attributes: Attributes?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .alternativeDistributionPackageDeltas,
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

extension AlternativeDistributionPackageDelta {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case alternativeDistributionPackageDeltas
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var url: URL?

        public var urlExpirationDate: String?

        public var alternativeDistributionKeyBlob: String?

        public var fileChecksum: String?

        public init(
            url: URL? = nil,
            urlExpirationDate: String? = nil,
            alternativeDistributionKeyBlob: String? = nil,
            fileChecksum: String? = nil
        ) {
            self.url = url
            self.urlExpirationDate = urlExpirationDate
            self.alternativeDistributionKeyBlob = alternativeDistributionKeyBlob
            self.fileChecksum = fileChecksum
        }

        private enum CodingKeys: String, CodingKey {
            case url
            case urlExpirationDate
            case alternativeDistributionKeyBlob
            case fileChecksum
        }
    }
}
