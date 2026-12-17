import Foundation
import AppStoreConnectKit_Core

public struct SubscriptionPriceChangePreviewResponse: Hashable, Codable, Sendable {
    public var data: SubscriptionPriceChangePreview

    public var links: DocumentLinks

    public init(
        data: SubscriptionPriceChangePreview,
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
