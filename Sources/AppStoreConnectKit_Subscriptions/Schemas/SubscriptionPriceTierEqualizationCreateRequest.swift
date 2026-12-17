import Foundation

public struct SubscriptionPriceTierEqualizationCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension SubscriptionPriceTierEqualizationCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionPriceTierEqualizations

        public var attributes: Attributes?

        public var relationships: Relationships

        public init(
            type: `Type` = .subscriptionPriceTierEqualizations,
            attributes: Attributes? = nil,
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

extension SubscriptionPriceTierEqualizationCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionPriceTierEqualizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var additionalPriceTiers: [ProposedSubscriptionPriceTier]?

        public init(additionalPriceTiers: [ProposedSubscriptionPriceTier]? = nil) {
            self.additionalPriceTiers = additionalPriceTiers
        }

        private enum CodingKeys: String, CodingKey {
            case additionalPriceTiers
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var subscription: Subscription

        public var basePricePoint: BasePricePoint

        public init(
            subscription: Subscription,
            basePricePoint: BasePricePoint
        ) {
            self.subscription = subscription
            self.basePricePoint = basePricePoint
        }

        private enum CodingKeys: String, CodingKey {
            case subscription
            case basePricePoint
        }
    }
}

extension SubscriptionPriceTierEqualizationCreateRequest.DataValue.Relationships {
    public struct Subscription: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct BasePricePoint: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension SubscriptionPriceTierEqualizationCreateRequest.DataValue.Relationships.Subscription {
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

extension SubscriptionPriceTierEqualizationCreateRequest.DataValue.Relationships.Subscription.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptions
    }
}

extension SubscriptionPriceTierEqualizationCreateRequest.DataValue.Relationships.BasePricePoint {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionPricePoints

        public var id: String

        public init(
            type: `Type` = .subscriptionPricePoints,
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

extension SubscriptionPriceTierEqualizationCreateRequest.DataValue.Relationships.BasePricePoint.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionPricePoints
    }
}
