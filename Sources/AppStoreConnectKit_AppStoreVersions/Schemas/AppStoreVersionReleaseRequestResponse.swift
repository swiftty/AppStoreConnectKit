import Foundation
import AppStoreConnectKit_Core

public struct AppStoreVersionReleaseRequestResponse: Hashable, Codable, Sendable {
    public var data: AppStoreVersionReleaseRequest

    public var links: DocumentLinks

    public init(
        data: AppStoreVersionReleaseRequest,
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
