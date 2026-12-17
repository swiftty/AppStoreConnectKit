import Foundation

public struct WinBackOfferCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public var included: [WinBackOfferPriceInlineCreate]?

    public init(
        data: DataValue,
        included: [WinBackOfferPriceInlineCreate]? = nil
    ) {
        self.data = data
        self.included = included
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case included
    }
}

extension WinBackOfferCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .winBackOffers

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .winBackOffers,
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

extension WinBackOfferCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case winBackOffers
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var referenceName: String

        public var offerId: String

        public var duration: SubscriptionOfferDuration

        public var offerMode: SubscriptionOfferMode

        public var periodCount: Int

        public var customerEligibilityPaidSubscriptionDurationInMonths: Int

        public var customerEligibilityTimeSinceLastSubscribedInMonths: IntegerRange

        public var customerEligibilityWaitBetweenOffersInMonths: Int?

        public var startDate: String

        public var endDate: String?

        public var priority: Priority

        public var promotionIntent: PromotionIntent?

        public var targetSubscriptionPlanType: SubscriptionPlanType?

        public init(
            referenceName: String,
            offerId: String,
            duration: SubscriptionOfferDuration,
            offerMode: SubscriptionOfferMode,
            periodCount: Int,
            customerEligibilityPaidSubscriptionDurationInMonths: Int,
            customerEligibilityTimeSinceLastSubscribedInMonths: IntegerRange,
            customerEligibilityWaitBetweenOffersInMonths: Int? = nil,
            startDate: String,
            endDate: String? = nil,
            priority: Priority,
            promotionIntent: PromotionIntent? = nil,
            targetSubscriptionPlanType: SubscriptionPlanType? = nil
        ) {
            self.referenceName = referenceName
            self.offerId = offerId
            self.duration = duration
            self.offerMode = offerMode
            self.periodCount = periodCount
            self.customerEligibilityPaidSubscriptionDurationInMonths = customerEligibilityPaidSubscriptionDurationInMonths
            self.customerEligibilityTimeSinceLastSubscribedInMonths = customerEligibilityTimeSinceLastSubscribedInMonths
            self.customerEligibilityWaitBetweenOffersInMonths = customerEligibilityWaitBetweenOffersInMonths
            self.startDate = startDate
            self.endDate = endDate
            self.priority = priority
            self.promotionIntent = promotionIntent
            self.targetSubscriptionPlanType = targetSubscriptionPlanType
        }

        private enum CodingKeys: String, CodingKey {
            case referenceName
            case offerId
            case duration
            case offerMode
            case periodCount
            case customerEligibilityPaidSubscriptionDurationInMonths
            case customerEligibilityTimeSinceLastSubscribedInMonths
            case customerEligibilityWaitBetweenOffersInMonths
            case startDate
            case endDate
            case priority
            case promotionIntent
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

extension WinBackOfferCreateRequest.DataValue.Attributes {
    public struct Priority: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var high: Self { Self(rawValue: "HIGH") }
        public static var normal: Self { Self(rawValue: "NORMAL") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }

    public struct PromotionIntent: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var notPromoted: Self { Self(rawValue: "NOT_PROMOTED") }
        public static var useAutoGeneratedAssets: Self { Self(rawValue: "USE_AUTO_GENERATED_ASSETS") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension WinBackOfferCreateRequest.DataValue.Relationships {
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

extension WinBackOfferCreateRequest.DataValue.Relationships.Subscription {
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

extension WinBackOfferCreateRequest.DataValue.Relationships.Subscription.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptions
    }
}

extension WinBackOfferCreateRequest.DataValue.Relationships.Prices {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .winBackOfferPrices

        public var id: String

        public init(
            type: `Type` = .winBackOfferPrices,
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

extension WinBackOfferCreateRequest.DataValue.Relationships.Prices.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case winBackOfferPrices
    }
}
