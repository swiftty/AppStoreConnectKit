import Foundation
import AppStoreConnectKit_Core

public struct AppScreenshotsResponse: Hashable, Codable, Sendable {
    public var data: [AppScreenshot]

    public var included: [AppScreenshotSet]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [AppScreenshot],
        included: [AppScreenshotSet]? = nil,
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
