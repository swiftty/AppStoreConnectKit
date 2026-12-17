import Foundation
import AppStoreConnectKit_Core

public struct WebhookDelivery: Hashable, Codable, Sendable {
    public var type: `Type` = .webhookDeliveries

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .webhookDeliveries,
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

extension WebhookDelivery {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case webhookDeliveries
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var createdDate: String?

        public var deliveryState: DeliveryState?

        public var errorMessage: String?

        public var redelivery: Bool?

        public var sentDate: String?

        public var request: Request?

        public var response: Response?

        public init(
            createdDate: String? = nil,
            deliveryState: DeliveryState? = nil,
            errorMessage: String? = nil,
            redelivery: Bool? = nil,
            sentDate: String? = nil,
            request: Request? = nil,
            response: Response? = nil
        ) {
            self.createdDate = createdDate
            self.deliveryState = deliveryState
            self.errorMessage = errorMessage
            self.redelivery = redelivery
            self.sentDate = sentDate
            self.request = request
            self.response = response
        }

        private enum CodingKeys: String, CodingKey {
            case createdDate
            case deliveryState
            case errorMessage
            case redelivery
            case sentDate
            case request
            case response
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var event: Event?

        public init(event: Event? = nil) {
            self.event = event
        }

        private enum CodingKeys: String, CodingKey {
            case event
        }
    }
}

extension WebhookDelivery.Attributes {
    public struct DeliveryState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var succeeded: Self { Self(rawValue: "SUCCEEDED") }
        public static var failed: Self { Self(rawValue: "FAILED") }
        public static var pending: Self { Self(rawValue: "PENDING") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }

    public struct Request: Hashable, Codable, Sendable {
        public var url: URL?

        public init(url: URL? = nil) {
            self.url = url
        }

        private enum CodingKeys: String, CodingKey {
            case url
        }
    }

    public struct Response: Hashable, Codable, Sendable {
        public var httpStatusCode: Int?

        public var body: String?

        public init(
            httpStatusCode: Int? = nil,
            body: String? = nil
        ) {
            self.httpStatusCode = httpStatusCode
            self.body = body
        }

        private enum CodingKeys: String, CodingKey {
            case httpStatusCode
            case body
        }
    }
}

extension WebhookDelivery.Relationships {
    public struct Event: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension WebhookDelivery.Relationships.Event {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .webhookEvents

        public var id: String

        public init(
            type: `Type` = .webhookEvents,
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

extension WebhookDelivery.Relationships.Event.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case webhookEvents
    }
}
