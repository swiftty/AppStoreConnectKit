import Foundation

public struct InAppPurchasePricePoint: Hashable, Codable, Sendable {
    public var type: `Type` = .inAppPurchasePricePoints

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .inAppPurchasePricePoints,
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

extension InAppPurchasePricePoint {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchasePricePoints
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var customerPrice: String?

        public var proceeds: String?

        public init(
            customerPrice: String? = nil,
            proceeds: String? = nil
        ) {
            self.customerPrice = customerPrice
            self.proceeds = proceeds
        }

        private enum CodingKeys: String, CodingKey {
            case customerPrice
            case proceeds
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var territory: Territory?

        public var equalizations: Equalizations?

        public init(
            territory: Territory? = nil,
            equalizations: Equalizations? = nil
        ) {
            self.territory = territory
            self.equalizations = equalizations
        }

        private enum CodingKeys: String, CodingKey {
            case territory
            case equalizations
        }
    }
}

extension InAppPurchasePricePoint.Relationships {
    public struct Territory: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Equalizations: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }
}

extension InAppPurchasePricePoint.Relationships.Territory {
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

extension InAppPurchasePricePoint.Relationships.Territory.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case territories
    }
}
