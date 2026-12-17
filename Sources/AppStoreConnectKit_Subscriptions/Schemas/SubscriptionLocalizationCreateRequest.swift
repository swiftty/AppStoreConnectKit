import Foundation

public struct SubscriptionLocalizationCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension SubscriptionLocalizationCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionLocalizations

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .subscriptionLocalizations,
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

extension SubscriptionLocalizationCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String

        public var locale: String

        public var description: String?

        public init(
            name: String,
            locale: String,
            description: String? = nil
        ) {
            self.name = name
            self.locale = locale
            self.description = description
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case locale
            case description
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var subscription: Subscription

        public init(subscription: Subscription) {
            self.subscription = subscription
        }

        private enum CodingKeys: String, CodingKey {
            case subscription
        }
    }
}

extension SubscriptionLocalizationCreateRequest.DataValue.Relationships {
    public struct Subscription: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension SubscriptionLocalizationCreateRequest.DataValue.Relationships.Subscription {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptions

        public var id: String

        public init(
            type: `Type` = .subscriptions,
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

extension SubscriptionLocalizationCreateRequest.DataValue.Relationships.Subscription.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptions
    }
}
