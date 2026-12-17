import Foundation
import AppStoreConnectKit_Core

public struct WebhookPing: Hashable, Codable, Sendable {
    public var type: `Type` = .webhookPings

    public var id: String

    public var links: ResourceLinks?

    public init(
        type: `Type` = .webhookPings,
        id: String,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case links
    }
}

extension WebhookPing {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case webhookPings
    }
}
