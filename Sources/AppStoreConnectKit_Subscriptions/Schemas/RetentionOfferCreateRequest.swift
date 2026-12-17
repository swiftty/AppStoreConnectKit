import Foundation

public struct RetentionOfferCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public var included: [RetentionOfferPriceInlineCreate]?

    public init(
        data: DataValue,
        included: [RetentionOfferPriceInlineCreate]? = nil
    ) {
        self.data = data
        self.included = included
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case included
    }
}

extension RetentionOfferCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .retentionOffers

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .retentionOffers,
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

extension RetentionOfferCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case retentionOffers
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var referenceName: String

        public var offerId: String

        public var duration: SubscriptionOfferDuration

        public var offerMode: SubscriptionOfferMode

        public var periodCount: Int

        public var customerEligibilityPaidSubscriptionDurationInMonths: Int

        public var customerEligibilityWaitBetweenOffersInMonths: Int?

        public var targetSubscriptionPlanType: SubscriptionPlanType?

        public init(
            referenceName: String,
            offerId: String,
            duration: SubscriptionOfferDuration,
            offerMode: SubscriptionOfferMode,
            periodCount: Int,
            customerEligibilityPaidSubscriptionDurationInMonths: Int,
            customerEligibilityWaitBetweenOffersInMonths: Int? = nil,
            targetSubscriptionPlanType: SubscriptionPlanType? = nil
        ) {
            self.referenceName = referenceName
            self.offerId = offerId
            self.duration = duration
            self.offerMode = offerMode
            self.periodCount = periodCount
            self.customerEligibilityPaidSubscriptionDurationInMonths = customerEligibilityPaidSubscriptionDurationInMonths
            self.customerEligibilityWaitBetweenOffersInMonths = customerEligibilityWaitBetweenOffersInMonths
            self.targetSubscriptionPlanType = targetSubscriptionPlanType
        }

        private enum CodingKeys: String, CodingKey {
            case referenceName
            case offerId
            case duration
            case offerMode
            case periodCount
            case customerEligibilityPaidSubscriptionDurationInMonths
            case customerEligibilityWaitBetweenOffersInMonths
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

extension RetentionOfferCreateRequest.DataValue.Relationships {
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

extension RetentionOfferCreateRequest.DataValue.Relationships.Subscription {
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

extension RetentionOfferCreateRequest.DataValue.Relationships.Subscription.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptions
    }
}

extension RetentionOfferCreateRequest.DataValue.Relationships.Prices {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .retentionOfferPrices

        public var id: String

        public init(
            type: `Type` = .retentionOfferPrices,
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

extension RetentionOfferCreateRequest.DataValue.Relationships.Prices.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case retentionOfferPrices
    }
}
