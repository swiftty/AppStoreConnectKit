import Foundation
import AppStoreConnectKit_Core

public struct AppStoreVersionPhasedReleaseWithoutIncludesResponse: Hashable, Codable, Sendable {
    public var data: AppStoreVersionPhasedRelease

    public var links: DocumentLinks

    public init(
        data: AppStoreVersionPhasedRelease,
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
