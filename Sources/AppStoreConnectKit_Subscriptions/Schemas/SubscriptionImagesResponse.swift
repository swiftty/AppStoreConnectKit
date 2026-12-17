import Foundation
import AppStoreConnectKit_Core

public struct SubscriptionImagesResponse: Hashable, Codable, Sendable {
    public var data: [SubscriptionImage]

    public var included: [Subscription]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [SubscriptionImage],
        included: [Subscription]? = nil,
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
