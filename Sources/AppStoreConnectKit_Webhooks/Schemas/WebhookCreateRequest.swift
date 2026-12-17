import Foundation
import AppStoreConnectKit_Core

public struct WebhookCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension WebhookCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .webhooks

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .webhooks,
            attributes: Attributes,
            relationships: Relationships
        ) {
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case attributes
            case relationships
        }
    }
}

extension WebhookCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case webhooks
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var enabled: Bool

        public var eventTypes: [WebhookEventType]

        public var name: String

        public var secret: String

        public var url: URL

        public init(
            enabled: Bool,
            eventTypes: [WebhookEventType],
            name: String,
            secret: String,
            url: URL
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

    public struct Relationships: Hashable, Codable, Sendable {
        public var app: App

        public init(app: App) {
            self.app = app
        }

        private enum CodingKeys: String, CodingKey {
            case app
        }
    }
}

extension WebhookCreateRequest.DataValue.Relationships {
    public struct App: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension WebhookCreateRequest.DataValue.Relationships.App {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .apps

        public var id: String

        public init(
            type: `Type` = .apps,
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

extension WebhookCreateRequest.DataValue.Relationships.App.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}
