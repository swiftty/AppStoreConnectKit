import Foundation

public struct InAppPurchasePriceInlineCreate: Hashable, Codable, Sendable {
    public var type: `Type` = .inAppPurchasePrices

    public var id: String?

    public var attributes: Attributes?

    public var relationships: Relationships?

    public init(
        type: `Type` = .inAppPurchasePrices,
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

extension InAppPurchasePriceInlineCreate {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchasePrices
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var startDate: String?

        public var endDate: String?

        public init(
            startDate: String? = nil,
            endDate: String? = nil
        ) {
            self.startDate = startDate
            self.endDate = endDate
        }

        private enum CodingKeys: String, CodingKey {
            case startDate
            case endDate
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var inAppPurchaseV2: InAppPurchaseV2?

        public var inAppPurchasePricePoint: InAppPurchasePricePoint?

        public init(
            inAppPurchaseV2: InAppPurchaseV2? = nil,
            inAppPurchasePricePoint: InAppPurchasePricePoint? = nil
        ) {
            self.inAppPurchaseV2 = inAppPurchaseV2
            self.inAppPurchasePricePoint = inAppPurchasePricePoint
        }

        private enum CodingKeys: String, CodingKey {
            case inAppPurchaseV2
            case inAppPurchasePricePoint
        }
    }
}

extension InAppPurchasePriceInlineCreate.Relationships {
    public struct InAppPurchaseV2: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct InAppPurchasePricePoint: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension InAppPurchasePriceInlineCreate.Relationships.InAppPurchaseV2 {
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

extension InAppPurchasePriceInlineCreate.Relationships.InAppPurchaseV2.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchases
    }
}

extension InAppPurchasePriceInlineCreate.Relationships.InAppPurchasePricePoint {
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

extension InAppPurchasePriceInlineCreate.Relationships.InAppPurchasePricePoint.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchasePricePoints
    }
}
