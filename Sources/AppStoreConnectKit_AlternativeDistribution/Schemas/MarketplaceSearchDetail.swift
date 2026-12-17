import Foundation
import AppStoreConnectKit_Core

public struct MarketplaceSearchDetail: Hashable, Codable, Sendable {
    public var type: `Type` = .marketplaceSearchDetails

    public var id: String

    public var attributes: Attributes?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .marketplaceSearchDetails,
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

extension MarketplaceSearchDetail {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case marketplaceSearchDetails
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var catalogUrl: URL?

        public init(catalogUrl: URL? = nil) {
            self.catalogUrl = catalogUrl
        }

        private enum CodingKeys: String, CodingKey {
            case catalogUrl
        }
    }
}
