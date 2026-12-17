import Foundation
import AppStoreConnectKit_Core

public struct SubscriptionLocalizationsResponse: Hashable, Codable, Sendable {
    public var data: [SubscriptionLocalization]

    public var included: [Subscription]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [SubscriptionLocalization],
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
