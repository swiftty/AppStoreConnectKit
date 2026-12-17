import Foundation
import AppStoreConnectKit_Core

public struct MarketplaceWebhook: Hashable, Codable, Sendable {
    public var type: `Type` = .marketplaceWebhooks

    public var id: String

    public var attributes: Attributes?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .marketplaceWebhooks,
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

extension MarketplaceWebhook {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case marketplaceWebhooks
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var endpointUrl: URL?

        public init(endpointUrl: URL? = nil) {
            self.endpointUrl = endpointUrl
        }

        private enum CodingKeys: String, CodingKey {
            case endpointUrl
        }
    }
}
