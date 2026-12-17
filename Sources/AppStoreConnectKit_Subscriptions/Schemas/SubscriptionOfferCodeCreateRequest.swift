import Foundation

public struct SubscriptionOfferCodeCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public var included: [SubscriptionOfferCodePriceInlineCreate]?

    public init(
        data: DataValue,
        included: [SubscriptionOfferCodePriceInlineCreate]? = nil
    ) {
        self.data = data
        self.included = included
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case included
    }
}

extension SubscriptionOfferCodeCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionOfferCodes

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .subscriptionOfferCodes,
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

extension SubscriptionOfferCodeCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionOfferCodes
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String

        public var customerEligibilities: [SubscriptionCustomerEligibility]

        public var offerEligibility: SubscriptionOfferEligibility

        public var duration: SubscriptionOfferDuration

        public var offerMode: SubscriptionOfferMode

        public var numberOfPeriods: Int

        public var autoRenewEnabled: Bool?

        public var targetSubscriptionPlanType: SubscriptionPlanType?

        public init(
            name: String,
            customerEligibilities: [SubscriptionCustomerEligibility],
            offerEligibility: SubscriptionOfferEligibility,
            duration: SubscriptionOfferDuration,
            offerMode: SubscriptionOfferMode,
            numberOfPeriods: Int,
            autoRenewEnabled: Bool? = nil,
            targetSubscriptionPlanType: SubscriptionPlanType? = nil
        ) {
            self.name = name
            self.customerEligibilities = customerEligibilities
            self.offerEligibility = offerEligibility
            self.duration = duration
            self.offerMode = offerMode
            self.numberOfPeriods = numberOfPeriods
            self.autoRenewEnabled = autoRenewEnabled
            self.targetSubscriptionPlanType = targetSubscriptionPlanType
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case customerEligibilities
            case offerEligibility
            case duration
            case offerMode
            case numberOfPeriods
            case autoRenewEnabled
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

extension SubscriptionOfferCodeCreateRequest.DataValue.Relationships {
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

extension SubscriptionOfferCodeCreateRequest.DataValue.Relationships.Subscription {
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

extension SubscriptionOfferCodeCreateRequest.DataValue.Relationships.Subscription.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptions
    }
}

extension SubscriptionOfferCodeCreateRequest.DataValue.Relationships.Prices {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionOfferCodePrices

        public var id: String

        public init(
            type: `Type` = .subscriptionOfferCodePrices,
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

extension SubscriptionOfferCodeCreateRequest.DataValue.Relationships.Prices.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionOfferCodePrices
    }
}
