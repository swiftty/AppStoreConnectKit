import Foundation
import AppStoreConnectKit_Core

public struct SubscriptionPriceTiersResponse: Hashable, Codable, Sendable {
    public var data: [SubscriptionPriceTier]

    public var included: [SubscriptionPricePoint]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [SubscriptionPriceTier],
        included: [SubscriptionPricePoint]? = nil,
        links: PagedDocumentLinks,
        meta: PagingInformation? = nil
    ) {
        self.data = data
        self.included = included
        self.links = links
        self.meta = meta
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case included
        case links
        case meta
    }
}
