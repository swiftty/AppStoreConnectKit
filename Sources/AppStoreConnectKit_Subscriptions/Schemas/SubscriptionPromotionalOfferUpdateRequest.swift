import Foundation

public struct SubscriptionPromotionalOfferUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public var included: [SubscriptionPromotionalOfferPriceInlineCreate]?

    public init(
        data: DataValue,
        included: [SubscriptionPromotionalOfferPriceInlineCreate]? = nil
    ) {
        self.data = data
        self.included = included
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case included
    }
}

extension SubscriptionPromotionalOfferUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionPromotionalOffers

        public var id: String

        public var relationships: Relationships?

        public init(
            type: `Type` = .subscriptionPromotionalOffers,
            id: String,
            relationships: Relationships? = nil
        ) {
            self.type = type
            self.id = id
            self.relationships = relationships
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
            case relationships
        }
    }
}

extension SubscriptionPromotionalOfferUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionPromotionalOffers
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var prices: Prices?

        public init(prices: Prices? = nil) {
            self.prices = prices
        }

        private enum CodingKeys: String, CodingKey {
            case prices
        }
    }
}

extension SubscriptionPromotionalOfferUpdateRequest.DataValue.Relationships {
    public struct Prices: Hashable, Codable, Sendable {
        public var data: [DataValue]?

        public init(data: [DataValue]? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension SubscriptionPromotionalOfferUpdateRequest.DataValue.Relationships.Prices {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionPromotionalOfferPrices

        public var id: String

        public init(
            type: `Type` = .subscriptionPromotionalOfferPrices,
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

extension SubscriptionPromotionalOfferUpdateRequest.DataValue.Relationships.Prices.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionPromotionalOfferPrices
    }
}
