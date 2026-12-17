import Foundation

public struct SubscriptionPriceCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public var included: [SubscriptionPriceTierInlineCreate]?

    public init(
        data: DataValue,
        included: [SubscriptionPriceTierInlineCreate]? = nil
    ) {
        self.data = data
        self.included = included
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case included
    }
}

extension SubscriptionPriceCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionPrices

        public var attributes: Attributes?

        public var relationships: Relationships

        public init(
            type: `Type` = .subscriptionPrices,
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

extension SubscriptionPriceCreateRequest.DataValue {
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
        public var subscription: Subscription

        public var territory: Territory?

        public var subscriptionPricePoint: SubscriptionPricePoint

        public var additionalPriceTiers: AdditionalPriceTiers?

        public init(
            subscription: Subscription,
            territory: Territory? = nil,
            subscriptionPricePoint: SubscriptionPricePoint,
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

extension SubscriptionPriceCreateRequest.DataValue.Relationships {
    public struct Subscription: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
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
        public var data: DataValue

        public init(data: DataValue) {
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

extension SubscriptionPriceCreateRequest.DataValue.Relationships.Subscription {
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

extension SubscriptionPriceCreateRequest.DataValue.Relationships.Subscription.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptions
    }
}

extension SubscriptionPriceCreateRequest.DataValue.Relationships.Territory {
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

extension SubscriptionPriceCreateRequest.DataValue.Relationships.Territory.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case territories
    }
}

extension SubscriptionPriceCreateRequest.DataValue.Relationships.SubscriptionPricePoint {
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

extension SubscriptionPriceCreateRequest.DataValue.Relationships.SubscriptionPricePoint.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionPricePoints
    }
}

extension SubscriptionPriceCreateRequest.DataValue.Relationships.AdditionalPriceTiers {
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

extension SubscriptionPriceCreateRequest.DataValue.Relationships.AdditionalPriceTiers.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionPriceTiers
    }
}
