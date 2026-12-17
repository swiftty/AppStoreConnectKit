import Foundation

public struct SubscriptionPlanAvailabilityCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension SubscriptionPlanAvailabilityCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionPlanAvailabilities

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .subscriptionPlanAvailabilities,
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

extension SubscriptionPlanAvailabilityCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionPlanAvailabilities
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var availableInNewTerritories: Bool?

        public var planType: SubscriptionPlanType

        public init(
            availableInNewTerritories: Bool? = nil,
            planType: SubscriptionPlanType
        ) {
            self.availableInNewTerritories = availableInNewTerritories
            self.planType = planType
        }

        private enum CodingKeys: String, CodingKey {
            case availableInNewTerritories
            case planType
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var availableTerritories: AvailableTerritories

        public var subscription: Subscription

        public init(
            availableTerritories: AvailableTerritories,
            subscription: Subscription
        ) {
            self.availableTerritories = availableTerritories
            self.subscription = subscription
        }

        private enum CodingKeys: String, CodingKey {
            case availableTerritories
            case subscription
        }
    }
}

extension SubscriptionPlanAvailabilityCreateRequest.DataValue.Relationships {
    public struct AvailableTerritories: Hashable, Codable, Sendable {
        public var data: [DataValue]

        public init(data: [DataValue]) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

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

extension SubscriptionPlanAvailabilityCreateRequest.DataValue.Relationships.AvailableTerritories {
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

extension SubscriptionPlanAvailabilityCreateRequest.DataValue.Relationships.AvailableTerritories.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case territories
    }
}

extension SubscriptionPlanAvailabilityCreateRequest.DataValue.Relationships.Subscription {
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

extension SubscriptionPlanAvailabilityCreateRequest.DataValue.Relationships.Subscription.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptions
    }
}
