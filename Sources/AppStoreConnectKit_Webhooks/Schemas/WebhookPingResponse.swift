import Foundation
import AppStoreConnectKit_Core

public struct WebhookPingResponse: Hashable, Codable, Sendable {
    public var data: WebhookPing

    public var links: DocumentLinks

    public init(
        data: WebhookPing,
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
