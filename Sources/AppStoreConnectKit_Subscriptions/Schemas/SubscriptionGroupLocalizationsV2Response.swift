import Foundation
import AppStoreConnectKit_Core

public struct SubscriptionGroupLocalizationsV2Response: Hashable, Codable, Sendable {
    public var data: [SubscriptionGroupLocalizationV2]

    public var included: [SubscriptionGroupVersion]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [SubscriptionGroupLocalizationV2],
        included: [SubscriptionGroupVersion]? = nil,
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
