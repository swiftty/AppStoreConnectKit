import Foundation
import AppStoreConnectKit_Core

public struct AppAssetLibraryVideoResponse: Hashable, Codable, Sendable {
    public var data: AppAssetLibraryVideo

    public var included: [AppAssetLibraryPlacement]?

    public var links: DocumentLinks

    public init(
        data: AppAssetLibraryVideo,
        included: [AppAssetLibraryPlacement]? = nil,
        links: DocumentLinks
    ) {
        self.data = data
        self.included = included
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case included
        case links
    }
}
