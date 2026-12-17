import Foundation
import AppStoreConnectKit_Core

public struct InAppPurchaseOfferCodeCustomCodesResponse: Hashable, Codable, Sendable {
    public var data: [InAppPurchaseOfferCodeCustomCode]

    public var included: [Actor]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [InAppPurchaseOfferCodeCustomCode],
        included: [Actor]? = nil,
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
