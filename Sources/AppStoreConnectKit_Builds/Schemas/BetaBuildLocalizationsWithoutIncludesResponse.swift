import Foundation
import AppStoreConnectKit_Core

public struct BetaBuildLocalizationsWithoutIncludesResponse: Hashable, Codable, Sendable {
    public var data: [BetaBuildLocalization]

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [BetaBuildLocalization],
        links: PagedDocumentLinks,
        meta: PagingInformation? = nil
    ) {
        self.data = data
        self.links = links
        self.meta = meta
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case links
        case meta
    }
}
