import Foundation

public struct Webhook: Hashable, Codable, Sendable {
    public var type: `Type` = .webhooks

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .webhooks,
        id: String,
        attributes: Attributes? = nil,
        relationships: Relationships? = nil,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.attributes = attributes
        self.relationships = relationships
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case attributes
        case relationships
        case links
    }
}

extension Webhook {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case webhooks
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var enabled: Bool?

        public var eventTypes: [WebhookEventType]?

        public var name: String?

        public var url: URL?

        public init(
            enabled: Bool? = nil,
            eventTypes: [WebhookEventType]? = nil,
            name: String? = nil,
            url: URL? = nil
        ) {
            self.enabled = enabled
            self.eventTypes = eventTypes
            self.name = name
            self.url = url
        }

        private enum CodingKeys: String, CodingKey {
            case enabled
            case eventTypes
            case name
            case url
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var app: App?

        public var deliveries: Deliveries?

        public init(
            app: App? = nil,
            deliveries: Deliveries? = nil
        ) {
            self.app = app
            self.deliveries = deliveries
        }

        private enum CodingKeys: String, CodingKey {
            case app
            case deliveries
        }
    }
}

extension Webhook.Relationships {
    public struct App: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Deliveries: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }
}

extension Webhook.Relationships.App {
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

extension Webhook.Relationships.App.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}
