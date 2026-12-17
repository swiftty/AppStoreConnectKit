import Foundation
import AppStoreConnectKit_Core

public struct InAppPurchasePrice: Hashable, Codable, Sendable {
    public var type: `Type` = .inAppPurchasePrices

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .inAppPurchasePrices,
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

extension InAppPurchasePrice {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchasePrices
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var startDate: String?

        public var endDate: String?

        public var manual: Bool?

        public init(
            startDate: String? = nil,
            endDate: String? = nil,
            manual: Bool? = nil
        ) {
            self.startDate = startDate
            self.endDate = endDate
            self.manual = manual
        }

        private enum CodingKeys: String, CodingKey {
            case startDate
            case endDate
            case manual
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var inAppPurchasePricePoint: InAppPurchasePricePoint?

        public var territory: Territory?

        public init(
            inAppPurchasePricePoint: InAppPurchasePricePoint? = nil,
            territory: Territory? = nil
        ) {
            self.inAppPurchasePricePoint = inAppPurchasePricePoint
            self.territory = territory
        }

        private enum CodingKeys: String, CodingKey {
            case inAppPurchasePricePoint
            case territory
        }
    }
}

extension InAppPurchasePrice.Relationships {
    public struct InAppPurchasePricePoint: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Territory: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension InAppPurchasePrice.Relationships.InAppPurchasePricePoint {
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

extension InAppPurchasePrice.Relationships.InAppPurchasePricePoint.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchasePricePoints
    }
}

extension InAppPurchasePrice.Relationships.Territory {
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

extension InAppPurchasePrice.Relationships.Territory.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case territories
    }
}
