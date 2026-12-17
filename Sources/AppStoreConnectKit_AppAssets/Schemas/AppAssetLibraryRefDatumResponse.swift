import Foundation
import AppStoreConnectKit_Core

public struct AppAssetLibraryRefDatumResponse: Hashable, Codable, Sendable {
    public var data: AppAssetLibraryRefDatum

    public var links: DocumentLinks

    public init(
        data: AppAssetLibraryRefDatum,
        links: DocumentLinks
    ) {
        self.data = data
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case links
    }
}
