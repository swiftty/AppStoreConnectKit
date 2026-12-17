import Foundation
import AppStoreConnectKit_Core

public struct SubscriptionPrice: Hashable, Codable, Sendable {
    public var type: `Type` = .subscriptionPrices

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .subscriptionPrices,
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

extension SubscriptionPrice {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionPrices
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var startDate: String?

        public var preserved: Bool?

        public var planType: SubscriptionPlanType?

        public init(
            startDate: String? = nil,
            preserved: Bool? = nil,
            planType: SubscriptionPlanType? = nil
        ) {
            self.startDate = startDate
            self.preserved = preserved
            self.planType = planType
        }

        private enum CodingKeys: String, CodingKey {
            case startDate
            case preserved
            case planType
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var territory: Territory?

        public var subscriptionPricePoint: SubscriptionPricePoint?

        public var additionalPriceTiers: AdditionalPriceTiers?

        public init(
            territory: Territory? = nil,
            subscriptionPricePoint: SubscriptionPricePoint? = nil,
            additionalPriceTiers: AdditionalPriceTiers? = nil
        ) {
            self.territory = territory
            self.subscriptionPricePoint = subscriptionPricePoint
            self.additionalPriceTiers = additionalPriceTiers
        }

        private enum CodingKeys: String, CodingKey {
            case territory
            case subscriptionPricePoint
            case additionalPriceTiers
        }
    }
}

extension SubscriptionPrice.Relationships {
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

    public struct AdditionalPriceTiers: Hashable, Codable, Sendable {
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

extension SubscriptionPrice.Relationships.Territory {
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

extension SubscriptionPrice.Relationships.Territory.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case territories
    }
}

extension SubscriptionPrice.Relationships.SubscriptionPricePoint {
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

extension SubscriptionPrice.Relationships.SubscriptionPricePoint.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionPricePoints
    }
}

extension SubscriptionPrice.Relationships.AdditionalPriceTiers {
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

extension SubscriptionPrice.Relationships.AdditionalPriceTiers.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionPriceTiers
    }
}
