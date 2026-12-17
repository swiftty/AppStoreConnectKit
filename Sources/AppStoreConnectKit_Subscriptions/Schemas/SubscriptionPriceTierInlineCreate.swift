import Foundation

public struct SubscriptionPriceTierInlineCreate: Hashable, Codable, Sendable {
    public var type: `Type` = .subscriptionPriceTiers

    public var id: String?

    public var attributes: Attributes?

    public var relationships: Relationships?

    public init(
        type: `Type` = .subscriptionPriceTiers,
        id: String? = nil,
        attributes: Attributes? = nil,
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

extension SubscriptionPriceTierInlineCreate {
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

extension SubscriptionPriceTierInlineCreate.Relationships {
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

extension SubscriptionPriceTierInlineCreate.Relationships.SubscriptionPricePoint {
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

extension SubscriptionPriceTierInlineCreate.Relationships.SubscriptionPricePoint.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionPricePoints
    }
}
