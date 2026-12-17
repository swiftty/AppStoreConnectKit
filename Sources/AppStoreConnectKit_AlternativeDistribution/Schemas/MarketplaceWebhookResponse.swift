import Foundation
import AppStoreConnectKit_Core

public struct MarketplaceWebhookResponse: Hashable, Codable, Sendable {
    public var data: MarketplaceWebhook

    public var links: DocumentLinks

    public init(
        data: MarketplaceWebhook,
        links: DocumentLinks
    ) {
        self.data = data
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case links
    }
}
