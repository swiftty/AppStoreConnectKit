import Foundation
import AppStoreConnectKit_Core

public struct WebhookDeliveryResponse: Hashable, Codable, Sendable {
    public var data: WebhookDelivery

    public var included: [WebhookEvent]?

    public var links: DocumentLinks

    public init(
        data: WebhookDelivery,
        included: [WebhookEvent]? = nil,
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
