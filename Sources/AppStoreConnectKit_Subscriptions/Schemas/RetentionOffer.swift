import Foundation
import AppStoreConnectKit_Core

public struct RetentionOffer: Hashable, Codable, Sendable {
    public var type: `Type` = .retentionOffers

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .retentionOffers,
        id: String,
        attributes: Attributes? = nil,
        relationships: Relationships? = nil,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.attributes = attributes
        self.relationships = relationships
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case attributes
        case relationships
        case links
    }
}

extension RetentionOffer {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case retentionOffers
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var referenceName: String?

        public var offerId: String?

        public var duration: SubscriptionOfferDuration?

        public var offerMode: SubscriptionOfferMode?

        public var periodCount: Int?

        public var customerEligibilityPaidSubscriptionDurationInMonths: Int?

        public var customerEligibilityWaitBetweenOffersInMonths: Int?

        public var targetSubscriptionPlanType: SubscriptionPlanType?

        public init(
            referenceName: String? = nil,
            offerId: String? = nil,
            duration: SubscriptionOfferDuration? = nil,
            offerMode: SubscriptionOfferMode? = nil,
            periodCount: Int? = nil,
            customerEligibilityPaidSubscriptionDurationInMonths: Int? = nil,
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

extension RetentionOffer.Relationships {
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
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }
}

extension RetentionOffer.Relationships.Subscription {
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

extension RetentionOffer.Relationships.Subscription.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptions
    }
}

extension RetentionOffer.Relationships.Prices {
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

extension RetentionOffer.Relationships.Prices.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case retentionOfferPrices
    }
}
