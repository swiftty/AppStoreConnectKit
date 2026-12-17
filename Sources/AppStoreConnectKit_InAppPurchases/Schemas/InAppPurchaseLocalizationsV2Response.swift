import Foundation
import AppStoreConnectKit_Core

public struct InAppPurchaseLocalizationsV2Response: Hashable, Codable, Sendable {
    public var data: [InAppPurchaseLocalizationV2]

    public var included: [InAppPurchaseVersion]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [InAppPurchaseLocalizationV2],
        included: [InAppPurchaseVersion]? = nil,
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
