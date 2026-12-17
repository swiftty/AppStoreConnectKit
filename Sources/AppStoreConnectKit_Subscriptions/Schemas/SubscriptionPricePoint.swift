import Foundation
import AppStoreConnectKit_Core

public struct SubscriptionPricePoint: Hashable, Codable, Sendable {
    public var type: `Type` = .subscriptionPricePoints

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .subscriptionPricePoints,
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

extension SubscriptionPricePoint {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionPricePoints
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var customerPrice: String?

        public var proceeds: String?

        public var proceedsYear2: String?

        public init(
            customerPrice: String? = nil,
            proceeds: String? = nil,
            proceedsYear2: String? = nil
        ) {
            self.customerPrice = customerPrice
            self.proceeds = proceeds
            self.proceedsYear2 = proceedsYear2
        }

        private enum CodingKeys: String, CodingKey {
            case customerPrice
            case proceeds
            case proceedsYear2
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var territory: Territory?

        public var equalizations: Equalizations?

        public var adjustedEqualizations: AdjustedEqualizations?

        public init(
            territory: Territory? = nil,
            equalizations: Equalizations? = nil,
            adjustedEqualizations: AdjustedEqualizations? = nil
        ) {
            self.territory = territory
            self.equalizations = equalizations
            self.adjustedEqualizations = adjustedEqualizations
        }

        private enum CodingKeys: String, CodingKey {
            case territory
            case equalizations
            case adjustedEqualizations
        }
    }
}

extension SubscriptionPricePoint.Relationships {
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

    public struct AdjustedEqualizations: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }
}

extension SubscriptionPricePoint.Relationships.Territory {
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

extension SubscriptionPricePoint.Relationships.Territory.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case territories
    }
}
