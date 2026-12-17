import Foundation
import AppStoreConnectKit_Core

public struct WebhookUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension WebhookUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .webhooks

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .webhooks,
            id: String,
            attributes: Attributes? = nil
        ) {
            self.type = type
            self.id = id
            self.attributes = attributes
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
            case attributes
        }
    }
}

extension WebhookUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case webhooks
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var enabled: Bool?

        public var eventTypes: [WebhookEventType]?

        public var name: String?

        public var secret: String?

        public var url: URL?

        public init(
            enabled: Bool? = nil,
            eventTypes: [WebhookEventType]? = nil,
            name: String? = nil,
            secret: String? = nil,
            url: URL? = nil
        ) {
            self.enabled = enabled
            self.eventTypes = eventTypes
            self.name = name
            self.secret = secret
            self.url = url
        }

        private enum CodingKeys: String, CodingKey {
            case enabled
            case eventTypes
            case name
            case secret
            case url
        }
    }
}
