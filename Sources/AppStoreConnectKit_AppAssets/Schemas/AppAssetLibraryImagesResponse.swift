import Foundation
import AppStoreConnectKit_Core

public struct AppAssetLibraryImagesResponse: Hashable, Codable, Sendable {
    public var data: [AppAssetLibraryImage]

    public var included: [AppAssetLibraryPlacement]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [AppAssetLibraryImage],
        included: [AppAssetLibraryPlacement]? = nil,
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
