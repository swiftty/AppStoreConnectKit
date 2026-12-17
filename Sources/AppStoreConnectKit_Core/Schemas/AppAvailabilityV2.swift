import Foundation

public struct AppAvailabilityV2: Hashable, Codable, Sendable {
    public var type: `Type` = .appAvailabilities

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .appAvailabilities,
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

extension AppAvailabilityV2 {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appAvailabilities
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var availableInNewTerritories: Bool?

        public init(availableInNewTerritories: Bool? = nil) {
            self.availableInNewTerritories = availableInNewTerritories
        }

        private enum CodingKeys: String, CodingKey {
            case availableInNewTerritories
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var territoryAvailabilities: TerritoryAvailabilities?

        public init(territoryAvailabilities: TerritoryAvailabilities? = nil) {
            self.territoryAvailabilities = territoryAvailabilities
        }

        private enum CodingKeys: String, CodingKey {
            case territoryAvailabilities
        }
    }
}

extension AppAvailabilityV2.Relationships {
    public struct TerritoryAvailabilities: Hashable, Codable, Sendable {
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

extension AppAvailabilityV2.Relationships.TerritoryAvailabilities {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .territoryAvailabilities

        public var id: String

        public init(
            type: `Type` = .territoryAvailabilities,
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

extension AppAvailabilityV2.Relationships.TerritoryAvailabilities.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case territoryAvailabilities
    }
}
