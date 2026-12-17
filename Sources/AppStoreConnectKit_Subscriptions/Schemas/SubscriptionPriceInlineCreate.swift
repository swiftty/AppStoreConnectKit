import Foundation

public struct SubscriptionPriceInlineCreate: Hashable, Codable, Sendable {
    public var type: `Type` = .subscriptionPrices

    public var id: String?

    public var attributes: Attributes?

    public var relationships: Relationships?

    public init(
        type: `Type` = .subscriptionPrices,
        id: String? = nil,
        attributes: Attributes? = nil,
        relationships: Relationships? = nil
    ) {
        self.type = type
        self.id = id
        self.attributes = attributes
        self.relationships = relationships
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case attributes
        case relationships
    }
}

extension SubscriptionPriceInlineCreate {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionPrices
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var startDate: String?

        public var preserveCurrentPrice: Bool?

        public var planType: SubscriptionPlanType?

        public init(
            startDate: String? = nil,
            preserveCurrentPrice: Bool? = nil,
            planType: SubscriptionPlanType? = nil
        ) {
            self.startDate = startDate
            self.preserveCurrentPrice = preserveCurrentPrice
            self.planType = planType
        }

        private enum CodingKeys: String, CodingKey {
            case startDate
            case preserveCurrentPrice
            case planType
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var subscription: Subscription?

        public var territory: Territory?

        public var subscriptionPricePoint: SubscriptionPricePoint?

        public var additionalPriceTiers: AdditionalPriceTiers?

        public init(
            subscription: Subscription? = nil,
            territory: Territory? = nil,
            subscriptionPricePoint: SubscriptionPricePoint? = nil,
            additionalPriceTiers: AdditionalPriceTiers? = nil
        ) {
            self.subscription = subscription
            self.territory = territory
            self.subscriptionPricePoint = subscriptionPricePoint
            self.additionalPriceTiers = additionalPriceTiers
        }

        private enum CodingKeys: String, CodingKey {
            case subscription
            case territory
            case subscriptionPricePoint
            case additionalPriceTiers
        }
    }
}

extension SubscriptionPriceInlineCreate.Relationships {
    public struct Subscription: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Territory: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct SubscriptionPricePoint: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct AdditionalPriceTiers: Hashable, Codable, Sendable {
        public var data: [DataValue]?

        public init(data: [DataValue]? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension SubscriptionPriceInlineCreate.Relationships.Subscription {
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

extension SubscriptionPriceInlineCreate.Relationships.Subscription.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptions
    }
}

extension SubscriptionPriceInlineCreate.Relationships.Territory {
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

extension SubscriptionPriceInlineCreate.Relationships.Territory.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case territories
    }
}

extension SubscriptionPriceInlineCreate.Relationships.SubscriptionPricePoint {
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

extension SubscriptionPriceInlineCreate.Relationships.SubscriptionPricePoint.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionPricePoints
    }
}

extension SubscriptionPriceInlineCreate.Relationships.AdditionalPriceTiers {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionPriceTiers

        public var id: String

        public init(
            type: `Type` = .subscriptionPriceTiers,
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

extension SubscriptionPriceInlineCreate.Relationships.AdditionalPriceTiers.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionPriceTiers
    }
}
