import Foundation

public struct SubscriptionPromotionalOfferInlineCreate: Hashable, Codable, Sendable {
    public var type: `Type` = .subscriptionPromotionalOffers

    public var id: String?

    public var attributes: Attributes

    public var relationships: Relationships?

    public init(
        type: `Type` = .subscriptionPromotionalOffers,
        id: String? = nil,
        attributes: Attributes,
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

extension SubscriptionPromotionalOfferInlineCreate {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionPromotionalOffers
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var duration: SubscriptionOfferDuration

        public var name: String

        public var numberOfPeriods: Int

        public var offerCode: String

        public var offerMode: SubscriptionOfferMode

        public var targetSubscriptionPlanType: SubscriptionPlanType?

        public init(
            duration: SubscriptionOfferDuration,
            name: String,
            numberOfPeriods: Int,
            offerCode: String,
            offerMode: SubscriptionOfferMode,
            targetSubscriptionPlanType: SubscriptionPlanType? = nil
        ) {
            self.duration = duration
            self.name = name
            self.numberOfPeriods = numberOfPeriods
            self.offerCode = offerCode
            self.offerMode = offerMode
            self.targetSubscriptionPlanType = targetSubscriptionPlanType
        }

        private enum CodingKeys: String, CodingKey {
            case duration
            case name
            case numberOfPeriods
            case offerCode
            case offerMode
            case targetSubscriptionPlanType
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var subscription: Subscription?

        public var prices: Prices?

        public init(
            subscription: Subscription? = nil,
            prices: Prices? = nil
        ) {
            self.subscription = subscription
            self.prices = prices
        }

        private enum CodingKeys: String, CodingKey {
            case subscription
            case prices
        }
    }
}

extension SubscriptionPromotionalOfferInlineCreate.Relationships {
    public struct Subscription: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Prices: Hashable, Codable, Sendable {
        public var data: [DataValue]?

        public init(data: [DataValue]? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension SubscriptionPromotionalOfferInlineCreate.Relationships.Subscription {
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

extension SubscriptionPromotionalOfferInlineCreate.Relationships.Subscription.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptions
    }
}

extension SubscriptionPromotionalOfferInlineCreate.Relationships.Prices {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionPromotionalOfferPrices

        public var id: String

        public init(
            type: `Type` = .subscriptionPromotionalOfferPrices,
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

extension SubscriptionPromotionalOfferInlineCreate.Relationships.Prices.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionPromotionalOfferPrices
    }
}
