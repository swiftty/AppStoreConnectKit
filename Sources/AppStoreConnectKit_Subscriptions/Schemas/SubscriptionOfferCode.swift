import Foundation
import AppStoreConnectKit_Core

public struct SubscriptionOfferCode: Hashable, Codable, Sendable {
    public var type: `Type` = .subscriptionOfferCodes

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .subscriptionOfferCodes,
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

extension SubscriptionOfferCode {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionOfferCodes
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String?

        public var customerEligibilities: [SubscriptionCustomerEligibility]?

        public var offerEligibility: SubscriptionOfferEligibility?

        public var duration: SubscriptionOfferDuration?

        public var offerMode: SubscriptionOfferMode?

        public var numberOfPeriods: Int?

        public var totalNumberOfCodes: Int?

        public var productionCodeCount: Int?

        public var sandboxCodeCount: Int?

        public var active: Bool?

        public var autoRenewEnabled: Bool?

        public var targetSubscriptionPlanType: SubscriptionPlanType?

        public init(
            name: String? = nil,
            customerEligibilities: [SubscriptionCustomerEligibility]? = nil,
            offerEligibility: SubscriptionOfferEligibility? = nil,
            duration: SubscriptionOfferDuration? = nil,
            offerMode: SubscriptionOfferMode? = nil,
            numberOfPeriods: Int? = nil,
            totalNumberOfCodes: Int? = nil,
            productionCodeCount: Int? = nil,
            sandboxCodeCount: Int? = nil,
            active: Bool? = nil,
            autoRenewEnabled: Bool? = nil,
            targetSubscriptionPlanType: SubscriptionPlanType? = nil
        ) {
            self.name = name
            self.customerEligibilities = customerEligibilities
            self.offerEligibility = offerEligibility
            self.duration = duration
            self.offerMode = offerMode
            self.numberOfPeriods = numberOfPeriods
            self.totalNumberOfCodes = totalNumberOfCodes
            self.productionCodeCount = productionCodeCount
            self.sandboxCodeCount = sandboxCodeCount
            self.active = active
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
            case totalNumberOfCodes
            case productionCodeCount
            case sandboxCodeCount
            case active
            case autoRenewEnabled
            case targetSubscriptionPlanType
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var subscription: Subscription?

        public var oneTimeUseCodes: OneTimeUseCodes?

        public var customCodes: CustomCodes?

        public var prices: Prices?

        public init(
            subscription: Subscription? = nil,
            oneTimeUseCodes: OneTimeUseCodes? = nil,
            customCodes: CustomCodes? = nil,
            prices: Prices? = nil
        ) {
            self.subscription = subscription
            self.oneTimeUseCodes = oneTimeUseCodes
            self.customCodes = customCodes
            self.prices = prices
        }

        private enum CodingKeys: String, CodingKey {
            case subscription
            case oneTimeUseCodes
            case customCodes
            case prices
        }
    }
}

extension SubscriptionOfferCode.Relationships {
    public struct Subscription: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct OneTimeUseCodes: Hashable, Codable, Sendable {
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

    public struct CustomCodes: Hashable, Codable, Sendable {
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

extension SubscriptionOfferCode.Relationships.Subscription {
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

extension SubscriptionOfferCode.Relationships.Subscription.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptions
    }
}

extension SubscriptionOfferCode.Relationships.OneTimeUseCodes {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionOfferCodeOneTimeUseCodes

        public var id: String

        public init(
            type: `Type` = .subscriptionOfferCodeOneTimeUseCodes,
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

extension SubscriptionOfferCode.Relationships.OneTimeUseCodes.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionOfferCodeOneTimeUseCodes
    }
}

extension SubscriptionOfferCode.Relationships.CustomCodes {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionOfferCodeCustomCodes

        public var id: String

        public init(
            type: `Type` = .subscriptionOfferCodeCustomCodes,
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

extension SubscriptionOfferCode.Relationships.CustomCodes.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionOfferCodeCustomCodes
    }
}

extension SubscriptionOfferCode.Relationships.Prices {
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

extension SubscriptionOfferCode.Relationships.Prices.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionOfferCodePrices
    }
}
