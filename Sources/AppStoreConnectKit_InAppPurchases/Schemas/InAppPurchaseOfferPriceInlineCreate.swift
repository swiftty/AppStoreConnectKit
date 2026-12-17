import Foundation

public struct InAppPurchaseOfferPriceInlineCreate: Hashable, Codable, Sendable {
    public var type: `Type` = .inAppPurchaseOfferPrices

    public var id: String?

    public var relationships: Relationships?

    public init(
        type: `Type` = .inAppPurchaseOfferPrices,
        id: String? = nil,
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

extension InAppPurchaseOfferPriceInlineCreate {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchaseOfferPrices
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var territory: Territory?

        public var pricePoint: PricePoint?

        public init(
            territory: Territory? = nil,
            pricePoint: PricePoint? = nil
        ) {
            self.territory = territory
            self.pricePoint = pricePoint
        }

        private enum CodingKeys: String, CodingKey {
            case territory
            case pricePoint
        }
    }
}

extension InAppPurchaseOfferPriceInlineCreate.Relationships {
    public struct Territory: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct PricePoint: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension InAppPurchaseOfferPriceInlineCreate.Relationships.Territory {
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

extension InAppPurchaseOfferPriceInlineCreate.Relationships.Territory.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case territories
    }
}

extension InAppPurchaseOfferPriceInlineCreate.Relationships.PricePoint {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .inAppPurchasePricePoints

        public var id: String

        public init(
            type: `Type` = .inAppPurchasePricePoints,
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

extension InAppPurchaseOfferPriceInlineCreate.Relationships.PricePoint.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchasePricePoints
    }
}
