import Foundation
import AppStoreConnectKit_Core

public struct BetaAppLocalizationsResponse: Hashable, Codable, Sendable {
    public var data: [BetaAppLocalization]

    public var included: [App]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [BetaAppLocalization],
        included: [App]? = nil,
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
