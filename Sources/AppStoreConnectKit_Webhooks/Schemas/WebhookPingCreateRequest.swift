import Foundation

public struct WebhookPingCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension WebhookPingCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .webhookPings

        public var relationships: Relationships

        public init(
            type: `Type` = .webhookPings,
            relationships: Relationships
        ) {
            self.type = type
            self.relationships = relationships
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case relationships
        }
    }
}

extension WebhookPingCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case webhookPings
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var webhook: Webhook

        public init(webhook: Webhook) {
            self.webhook = webhook
        }

        private enum CodingKeys: String, CodingKey {
            case webhook
        }
    }
}

extension WebhookPingCreateRequest.DataValue.Relationships {
    public struct Webhook: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension WebhookPingCreateRequest.DataValue.Relationships.Webhook {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .webhooks

        public var id: String

        public init(
            type: `Type` = .webhooks,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension WebhookPingCreateRequest.DataValue.Relationships.Webhook.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case webhooks
    }
}
