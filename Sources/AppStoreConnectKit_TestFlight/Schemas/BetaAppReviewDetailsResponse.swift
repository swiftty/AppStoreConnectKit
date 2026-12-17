import Foundation
import AppStoreConnectKit_Core

public struct BetaAppReviewDetailsResponse: Hashable, Codable, Sendable {
    public var data: [BetaAppReviewDetail]

    public var included: [App]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [BetaAppReviewDetail],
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
