import Foundation
import AppStoreConnectKit_Core

public struct AppStoreReviewAttachmentsResponse: Hashable, Codable, Sendable {
    public var data: [AppStoreReviewAttachment]

    public var included: [AppStoreReviewDetail]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [AppStoreReviewAttachment],
        included: [AppStoreReviewDetail]? = nil,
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
