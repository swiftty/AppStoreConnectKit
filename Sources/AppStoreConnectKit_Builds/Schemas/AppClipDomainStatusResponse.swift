import Foundation
import AppStoreConnectKit_Core

public struct AppClipDomainStatusResponse: Hashable, Codable, Sendable {
    public var data: AppClipDomainStatus

    public var links: DocumentLinks

    public init(
        data: AppClipDomainStatus,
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
