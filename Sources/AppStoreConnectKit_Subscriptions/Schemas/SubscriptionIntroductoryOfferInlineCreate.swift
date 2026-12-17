import Foundation

public struct SubscriptionIntroductoryOfferInlineCreate: Hashable, Codable, Sendable {
    public var type: `Type` = .subscriptionIntroductoryOffers

    public var id: String?

    public var attributes: Attributes

    public var relationships: Relationships?

    public init(
        type: `Type` = .subscriptionIntroductoryOffers,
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

extension SubscriptionIntroductoryOfferInlineCreate {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionIntroductoryOffers
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var startDate: String?

        public var endDate: String?

        public var duration: SubscriptionOfferDuration

        public var offerMode: SubscriptionOfferMode

        public var numberOfPeriods: Int

        public var targetSubscriptionPlanType: SubscriptionPlanType?

        public init(
            startDate: String? = nil,
            endDate: String? = nil,
            duration: SubscriptionOfferDuration,
            offerMode: SubscriptionOfferMode,
            numberOfPeriods: Int,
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

extension SubscriptionIntroductoryOfferInlineCreate.Relationships {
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

extension SubscriptionIntroductoryOfferInlineCreate.Relationships.Subscription {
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

extension SubscriptionIntroductoryOfferInlineCreate.Relationships.Subscription.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptions
    }
}

extension SubscriptionIntroductoryOfferInlineCreate.Relationships.Territory {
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

extension SubscriptionIntroductoryOfferInlineCreate.Relationships.Territory.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case territories
    }
}

extension SubscriptionIntroductoryOfferInlineCreate.Relationships.SubscriptionPricePoint {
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

extension SubscriptionIntroductoryOfferInlineCreate.Relationships.SubscriptionPricePoint.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionPricePoints
    }
}
