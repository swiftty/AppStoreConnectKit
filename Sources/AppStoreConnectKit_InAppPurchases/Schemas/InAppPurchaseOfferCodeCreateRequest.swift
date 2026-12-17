import Foundation

public struct InAppPurchaseOfferCodeCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public var included: [InAppPurchaseOfferPriceInlineCreate]?

    public init(
        data: DataValue,
        included: [InAppPurchaseOfferPriceInlineCreate]? = nil
    ) {
        self.data = data
        self.included = included
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case included
    }
}

extension InAppPurchaseOfferCodeCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .inAppPurchaseOfferCodes

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .inAppPurchaseOfferCodes,
            attributes: Attributes,
            relationships: Relationships
        ) {
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case attributes
            case relationships
        }
    }
}

extension InAppPurchaseOfferCodeCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchaseOfferCodes
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String

        public var customerEligibilities: [CustomerEligibilities]

        public init(
            name: String,
            customerEligibilities: [CustomerEligibilities]
        ) {
            self.name = name
            self.customerEligibilities = customerEligibilities
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case customerEligibilities
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var inAppPurchase: InAppPurchase

        public var prices: Prices

        public init(
            inAppPurchase: InAppPurchase,
            prices: Prices
        ) {
            self.inAppPurchase = inAppPurchase
            self.prices = prices
        }

        private enum CodingKeys: String, CodingKey {
            case inAppPurchase
            case prices
        }
    }
}

extension InAppPurchaseOfferCodeCreateRequest.DataValue.Attributes {
    public struct CustomerEligibilities: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var nonSpender: Self { Self(rawValue: "NON_SPENDER") }
        public static var activeSpender: Self { Self(rawValue: "ACTIVE_SPENDER") }
        public static var churnedSpender: Self { Self(rawValue: "CHURNED_SPENDER") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension InAppPurchaseOfferCodeCreateRequest.DataValue.Relationships {
    public struct InAppPurchase: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Prices: Hashable, Codable, Sendable {
        public var data: [DataValue]

        public init(data: [DataValue]) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension InAppPurchaseOfferCodeCreateRequest.DataValue.Relationships.InAppPurchase {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .inAppPurchases

        public var id: String

        public init(
            type: `Type` = .inAppPurchases,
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

extension InAppPurchaseOfferCodeCreateRequest.DataValue.Relationships.InAppPurchase.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchases
    }
}

extension InAppPurchaseOfferCodeCreateRequest.DataValue.Relationships.Prices {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .inAppPurchaseOfferPrices

        public var id: String

        public init(
            type: `Type` = .inAppPurchaseOfferPrices,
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

extension InAppPurchaseOfferCodeCreateRequest.DataValue.Relationships.Prices.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchaseOfferPrices
    }
}
