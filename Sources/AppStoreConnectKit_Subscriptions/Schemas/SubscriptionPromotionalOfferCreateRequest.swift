import Foundation

public struct SubscriptionPromotionalOfferCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public var included: [SubscriptionPromotionalOfferPriceInlineCreate]?

    public init(
        data: DataValue,
        included: [SubscriptionPromotionalOfferPriceInlineCreate]? = nil
    ) {
        self.data = data
        self.included = included
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case included
    }
}

extension SubscriptionPromotionalOfferCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionPromotionalOffers

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .subscriptionPromotionalOffers,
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

extension SubscriptionPromotionalOfferCreateRequest.DataValue {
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
        public var subscription: Subscription

        public var prices: Prices

        public init(
            subscription: Subscription,
            prices: Prices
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

extension SubscriptionPromotionalOfferCreateRequest.DataValue.Relationships {
    public struct Subscription: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Prices: Hashable, Codable, Sendable {
        public var data: [DataValue]

        public init(data: [DataValue]) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension SubscriptionPromotionalOfferCreateRequest.DataValue.Relationships.Subscription {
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

extension SubscriptionPromotionalOfferCreateRequest.DataValue.Relationships.Subscription.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptions
    }
}

extension SubscriptionPromotionalOfferCreateRequest.DataValue.Relationships.Prices {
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

extension SubscriptionPromotionalOfferCreateRequest.DataValue.Relationships.Prices.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionPromotionalOfferPrices
    }
}
