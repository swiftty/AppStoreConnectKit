import Foundation
import AppStoreConnectKit_Core

public struct SubscriptionLocalizationsV2Response: Hashable, Codable, Sendable {
    public var data: [SubscriptionLocalizationV2]

    public var included: [SubscriptionVersion]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [SubscriptionLocalizationV2],
        included: [SubscriptionVersion]? = nil,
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
