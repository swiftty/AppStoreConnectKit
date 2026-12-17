import Foundation

public struct WebhookDeliveryCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension WebhookDeliveryCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .webhookDeliveries

        public var relationships: Relationships

        public init(
            type: `Type` = .webhookDeliveries,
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

extension WebhookDeliveryCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case webhookDeliveries
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var template: Template

        public init(template: Template) {
            self.template = template
        }

        private enum CodingKeys: String, CodingKey {
            case template
        }
    }
}

extension WebhookDeliveryCreateRequest.DataValue.Relationships {
    public struct Template: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension WebhookDeliveryCreateRequest.DataValue.Relationships.Template {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .webhookDeliveries

        public var id: String

        public init(
            type: `Type` = .webhookDeliveries,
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

extension WebhookDeliveryCreateRequest.DataValue.Relationships.Template.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case webhookDeliveries
    }
}
