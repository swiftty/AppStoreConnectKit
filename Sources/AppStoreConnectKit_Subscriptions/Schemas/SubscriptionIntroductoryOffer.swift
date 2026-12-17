import Foundation
import AppStoreConnectKit_Core

public struct SubscriptionIntroductoryOffer: Hashable, Codable, Sendable {
    public var type: `Type` = .subscriptionIntroductoryOffers

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .subscriptionIntroductoryOffers,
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

extension SubscriptionIntroductoryOffer {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionIntroductoryOffers
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var startDate: String?

        public var endDate: String?

        public var duration: SubscriptionOfferDuration?

        public var offerMode: SubscriptionOfferMode?

        public var numberOfPeriods: Int?

        public var targetSubscriptionPlanType: SubscriptionPlanType?

        public init(
            startDate: String? = nil,
            endDate: String? = nil,
            duration: SubscriptionOfferDuration? = nil,
            offerMode: SubscriptionOfferMode? = nil,
            numberOfPeriods: Int? = nil,
            targetSubscriptionPlanType: SubscriptionPlanType? = nil
        ) {
            self.startDate = startDate
            self.endDate = endDate
            self.duration = duration
            self.offerMode = offerMode
            self.numberOfPeriods = numberOfPeriods
            self.targetSubscriptionPlanType = targetSubscriptionPlanType
        }

        private enum CodingKeys: String, CodingKey {
            case startDate
            case endDate
            case duration
            case offerMode
            case numberOfPeriods
            case targetSubscriptionPlanType
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var subscription: Subscription?

        public var territory: Territory?

        public var subscriptionPricePoint: SubscriptionPricePoint?

        public init(
            subscription: Subscription? = nil,
            territory: Territory? = nil,
            subscriptionPricePoint: SubscriptionPricePoint? = nil
        ) {
            self.subscription = subscription
            self.territory = territory
            self.subscriptionPricePoint = subscriptionPricePoint
        }

        private enum CodingKeys: String, CodingKey {
            case subscription
            case territory
            case subscriptionPricePoint
        }
    }
}

extension SubscriptionIntroductoryOffer.Relationships {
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
}

extension SubscriptionIntroductoryOffer.Relationships.Subscription {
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

extension SubscriptionIntroductoryOffer.Relationships.Subscription.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptions
    }
}

extension SubscriptionIntroductoryOffer.Relationships.Territory {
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

extension SubscriptionIntroductoryOffer.Relationships.Territory.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case territories
    }
}

extension SubscriptionIntroductoryOffer.Relationships.SubscriptionPricePoint {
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

extension SubscriptionIntroductoryOffer.Relationships.SubscriptionPricePoint.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionPricePoints
    }
}
