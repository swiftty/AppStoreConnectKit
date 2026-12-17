import Foundation
import AppStoreConnectKit_Core

public struct WebhookEvent: Hashable, Codable, Sendable {
    public var type: `Type` = .webhookEvents

    public var id: String

    public var attributes: Attributes?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .webhookEvents,
        id: String,
        attributes: Attributes? = nil,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.attributes = attributes
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case attributes
        case links
    }
}

extension WebhookEvent {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case webhookEvents
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var eventType: WebhookEventType?

        public var payload: String?

        public var ping: Bool?

        public var createdDate: String?

        public init(
            eventType: WebhookEventType? = nil,
            payload: String? = nil,
            ping: Bool? = nil,
            createdDate: String? = nil
        ) {
            self.eventType = eventType
            self.payload = payload
            self.ping = ping
            self.createdDate = createdDate
        }

        private enum CodingKeys: String, CodingKey {
            case eventType
            case payload
            case ping
            case createdDate
        }
    }
}
