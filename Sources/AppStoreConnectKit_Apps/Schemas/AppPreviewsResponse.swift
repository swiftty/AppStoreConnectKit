import Foundation
import AppStoreConnectKit_Core

public struct AppPreviewsResponse: Hashable, Codable, Sendable {
    public var data: [AppPreview]

    public var included: [AppPreviewSet]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [AppPreview],
        included: [AppPreviewSet]? = nil,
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
