import Foundation

public struct TerritoryAvailabilityInlineCreate: Hashable, Codable, Sendable {
    public var type: `Type` = .territoryAvailabilities

    public var id: String?

    public var attributes: Attributes?

    public var relationships: Relationships?

    public init(
        type: `Type` = .territoryAvailabilities,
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

extension TerritoryAvailabilityInlineCreate {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case territoryAvailabilities
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var available: Bool?

        public var releaseDate: String?

        public var preOrderEnabled: Bool?

        public init(
            available: Bool? = nil,
            releaseDate: String? = nil,
            preOrderEnabled: Bool? = nil
        ) {
            self.available = available
            self.releaseDate = releaseDate
            self.preOrderEnabled = preOrderEnabled
        }

        private enum CodingKeys: String, CodingKey {
            case available
            case releaseDate
            case preOrderEnabled
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var territory: Territory?

        public init(territory: Territory? = nil) {
            self.territory = territory
        }

        private enum CodingKeys: String, CodingKey {
            case territory
        }
    }
}

extension TerritoryAvailabilityInlineCreate.Relationships {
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

extension TerritoryAvailabilityInlineCreate.Relationships.Territory {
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

extension TerritoryAvailabilityInlineCreate.Relationships.Territory.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case territories
    }
}
