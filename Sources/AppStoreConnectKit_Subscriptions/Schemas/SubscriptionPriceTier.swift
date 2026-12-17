import Foundation
import AppStoreConnectKit_Core

public struct SubscriptionPriceTier: Hashable, Codable, Sendable {
    public var type: `Type` = .subscriptionPriceTiers

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .subscriptionPriceTiers,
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

extension SubscriptionPriceTier {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionPriceTiers
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var minQuantity: Int?

        public init(minQuantity: Int? = nil) {
            self.minQuantity = minQuantity
        }

        private enum CodingKeys: String, CodingKey {
            case minQuantity
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var subscriptionPricePoint: SubscriptionPricePoint?

        public init(subscriptionPricePoint: SubscriptionPricePoint? = nil) {
            self.subscriptionPricePoint = subscriptionPricePoint
        }

        private enum CodingKeys: String, CodingKey {
            case subscriptionPricePoint
        }
    }
}

extension SubscriptionPriceTier.Relationships {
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

extension SubscriptionPriceTier.Relationships.SubscriptionPricePoint {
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

extension SubscriptionPriceTier.Relationships.SubscriptionPricePoint.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionPricePoints
    }
}
