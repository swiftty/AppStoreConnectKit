import Foundation

public struct SubscriptionAvailabilityCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension SubscriptionAvailabilityCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionAvailabilities

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .subscriptionAvailabilities,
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

extension SubscriptionAvailabilityCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionAvailabilities
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var availableInNewTerritories: Bool

        public init(availableInNewTerritories: Bool) {
            self.availableInNewTerritories = availableInNewTerritories
        }

        private enum CodingKeys: String, CodingKey {
            case availableInNewTerritories
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var subscription: Subscription

        public var availableTerritories: AvailableTerritories

        public init(
            subscription: Subscription,
            availableTerritories: AvailableTerritories
        ) {
            self.subscription = subscription
            self.availableTerritories = availableTerritories
        }

        private enum CodingKeys: String, CodingKey {
            case subscription
            case availableTerritories
        }
    }
}

extension SubscriptionAvailabilityCreateRequest.DataValue.Relationships {
    public struct Subscription: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct AvailableTerritories: Hashable, Codable, Sendable {
        public var data: [DataValue]

        public init(data: [DataValue]) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension SubscriptionAvailabilityCreateRequest.DataValue.Relationships.Subscription {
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

extension SubscriptionAvailabilityCreateRequest.DataValue.Relationships.Subscription.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptions
    }
}

extension SubscriptionAvailabilityCreateRequest.DataValue.Relationships.AvailableTerritories {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .territories

        public var id: String

        public init(
            type: `Type` = .territories,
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

extension SubscriptionAvailabilityCreateRequest.DataValue.Relationships.AvailableTerritories.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case territories
    }
}
