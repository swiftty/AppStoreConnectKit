import Foundation
import AppStoreConnectKit_Core

public struct AlternativeDistributionKey: Hashable, Codable, Sendable {
    public var type: `Type` = .alternativeDistributionKeys

    public var id: String

    public var attributes: Attributes?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .alternativeDistributionKeys,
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

extension AlternativeDistributionKey {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case alternativeDistributionKeys
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var publicKey: String?

        public init(publicKey: String? = nil) {
            self.publicKey = publicKey
        }

        private enum CodingKeys: String, CodingKey {
            case publicKey
        }
    }
}
