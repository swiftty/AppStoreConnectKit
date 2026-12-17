import Foundation

public struct InAppPurchaseOfferCode: Hashable, Codable, Sendable {
    public var type: `Type` = .inAppPurchaseOfferCodes

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .inAppPurchaseOfferCodes,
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

extension InAppPurchaseOfferCode {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchaseOfferCodes
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String?

        public var customerEligibilities: [CustomerEligibilities]?

        public var productionCodeCount: Int?

        public var sandboxCodeCount: Int?

        public var active: Bool?

        public init(
            name: String? = nil,
            customerEligibilities: [CustomerEligibilities]? = nil,
            productionCodeCount: Int? = nil,
            sandboxCodeCount: Int? = nil,
            active: Bool? = nil
        ) {
            self.name = name
            self.customerEligibilities = customerEligibilities
            self.productionCodeCount = productionCodeCount
            self.sandboxCodeCount = sandboxCodeCount
            self.active = active
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case customerEligibilities
            case productionCodeCount
            case sandboxCodeCount
            case active
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var oneTimeUseCodes: OneTimeUseCodes?

        public var customCodes: CustomCodes?

        public var prices: Prices?

        public init(
            oneTimeUseCodes: OneTimeUseCodes? = nil,
            customCodes: CustomCodes? = nil,
            prices: Prices? = nil
        ) {
            self.oneTimeUseCodes = oneTimeUseCodes
            self.customCodes = customCodes
            self.prices = prices
        }

        private enum CodingKeys: String, CodingKey {
            case oneTimeUseCodes
            case customCodes
            case prices
        }
    }
}

extension InAppPurchaseOfferCode.Attributes {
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

extension InAppPurchaseOfferCode.Relationships {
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

extension InAppPurchaseOfferCode.Relationships.OneTimeUseCodes {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .inAppPurchaseOfferCodeOneTimeUseCodes

        public var id: String

        public init(
            type: `Type` = .inAppPurchaseOfferCodeOneTimeUseCodes,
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

extension InAppPurchaseOfferCode.Relationships.OneTimeUseCodes.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchaseOfferCodeOneTimeUseCodes
    }
}

extension InAppPurchaseOfferCode.Relationships.CustomCodes {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .inAppPurchaseOfferCodeCustomCodes

        public var id: String

        public init(
            type: `Type` = .inAppPurchaseOfferCodeCustomCodes,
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

extension InAppPurchaseOfferCode.Relationships.CustomCodes.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchaseOfferCodeCustomCodes
    }
}

extension InAppPurchaseOfferCode.Relationships.Prices {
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

extension InAppPurchaseOfferCode.Relationships.Prices.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchaseOfferPrices
    }
}
