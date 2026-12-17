import Foundation

public struct InAppPurchasePriceSchedule: Hashable, Codable, Sendable {
    public var type: `Type` = .inAppPurchasePriceSchedules

    public var id: String

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .inAppPurchasePriceSchedules,
        id: String,
        relationships: Relationships? = nil,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.relationships = relationships
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case relationships
        case links
    }
}

extension InAppPurchasePriceSchedule {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchasePriceSchedules
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var baseTerritory: BaseTerritory?

        public var manualPrices: ManualPrices?

        public var automaticPrices: AutomaticPrices?

        public init(
            baseTerritory: BaseTerritory? = nil,
            manualPrices: ManualPrices? = nil,
            automaticPrices: AutomaticPrices? = nil
        ) {
            self.baseTerritory = baseTerritory
            self.manualPrices = manualPrices
            self.automaticPrices = automaticPrices
        }

        private enum CodingKeys: String, CodingKey {
            case baseTerritory
            case manualPrices
            case automaticPrices
        }
    }
}

extension InAppPurchasePriceSchedule.Relationships {
    public struct BaseTerritory: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var data: DataValue?

        public init(
            links: RelationshipLinks? = nil,
            data: DataValue? = nil
        ) {
            self.links = links
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case data
        }
    }

    public struct ManualPrices: Hashable, Codable, Sendable {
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

    public struct AutomaticPrices: Hashable, Codable, Sendable {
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

extension InAppPurchasePriceSchedule.Relationships.BaseTerritory {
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

extension InAppPurchasePriceSchedule.Relationships.BaseTerritory.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case territories
    }
}

extension InAppPurchasePriceSchedule.Relationships.ManualPrices {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .inAppPurchasePrices

        public var id: String

        public init(
            type: `Type` = .inAppPurchasePrices,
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

extension InAppPurchasePriceSchedule.Relationships.ManualPrices.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchasePrices
    }
}

extension InAppPurchasePriceSchedule.Relationships.AutomaticPrices {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .inAppPurchasePrices

        public var id: String

        public init(
            type: `Type` = .inAppPurchasePrices,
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

extension InAppPurchasePriceSchedule.Relationships.AutomaticPrices.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchasePrices
    }
}
