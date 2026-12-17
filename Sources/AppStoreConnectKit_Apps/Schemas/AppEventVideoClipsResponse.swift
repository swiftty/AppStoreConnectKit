import Foundation
import AppStoreConnectKit_Core

public struct AppEventVideoClipsResponse: Hashable, Codable, Sendable {
    public var data: [AppEventVideoClip]

    public var included: [AppEventLocalization]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [AppEventVideoClip],
        included: [AppEventLocalization]? = nil,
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
