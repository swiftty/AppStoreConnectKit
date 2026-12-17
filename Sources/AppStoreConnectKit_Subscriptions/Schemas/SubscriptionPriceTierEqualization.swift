import Foundation
import AppStoreConnectKit_Core

public struct SubscriptionPriceTierEqualization: Hashable, Codable, Sendable {
    public var type: `Type` = .subscriptionPriceTierEqualizations

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .subscriptionPriceTierEqualizations,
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

extension SubscriptionPriceTierEqualization {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionPriceTierEqualizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var equalizedPrices: [SubscriptionEqualizedPriceTiersForTerritory]?

        public init(equalizedPrices: [SubscriptionEqualizedPriceTiersForTerritory]? = nil) {
            self.equalizedPrices = equalizedPrices
        }

        private enum CodingKeys: String, CodingKey {
            case equalizedPrices
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var priceTierPricePoints: PriceTierPricePoints?

        public init(priceTierPricePoints: PriceTierPricePoints? = nil) {
            self.priceTierPricePoints = priceTierPricePoints
        }

        private enum CodingKeys: String, CodingKey {
            case priceTierPricePoints
        }
    }
}

extension SubscriptionPriceTierEqualization.Relationships {
    public struct PriceTierPricePoints: Hashable, Codable, Sendable {
        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case meta
            case data
        }
    }
}

extension SubscriptionPriceTierEqualization.Relationships.PriceTierPricePoints {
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

extension SubscriptionPriceTierEqualization.Relationships.PriceTierPricePoints.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionPricePoints
    }
}
