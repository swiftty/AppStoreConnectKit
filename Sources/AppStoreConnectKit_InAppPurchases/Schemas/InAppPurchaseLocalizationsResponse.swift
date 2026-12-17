import Foundation
import AppStoreConnectKit_Core

public struct InAppPurchaseLocalizationsResponse: Hashable, Codable, Sendable {
    public var data: [InAppPurchaseLocalization]

    public var included: [InAppPurchaseV2]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [InAppPurchaseLocalization],
        included: [InAppPurchaseV2]? = nil,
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
