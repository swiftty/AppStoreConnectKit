import Foundation
import AppStoreConnectKit_Core

public struct SubscriptionPricePointsResponse: Hashable, Codable, Sendable {
    public var data: [SubscriptionPricePoint]

    public var included: [Territory]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [SubscriptionPricePoint],
        included: [Territory]? = nil,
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
