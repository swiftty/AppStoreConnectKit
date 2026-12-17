import Foundation
import AppStoreConnectKit_Core

public struct SubscriptionOfferCodeCustomCodesResponse: Hashable, Codable, Sendable {
    public var data: [SubscriptionOfferCodeCustomCode]

    public var included: [SubscriptionOfferCode]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [SubscriptionOfferCodeCustomCode],
        included: [SubscriptionOfferCode]? = nil,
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
