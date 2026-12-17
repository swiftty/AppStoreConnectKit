import Foundation
import AppStoreConnectKit_Core

public struct WebhookResponse: Hashable, Codable, Sendable {
    public var data: Webhook

    public var included: [App]?

    public var links: DocumentLinks

    public init(
        data: Webhook,
        included: [App]? = nil,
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
