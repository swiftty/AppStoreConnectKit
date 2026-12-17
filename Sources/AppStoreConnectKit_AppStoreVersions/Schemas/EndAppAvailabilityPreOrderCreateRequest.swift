import Foundation

public struct EndAppAvailabilityPreOrderCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension EndAppAvailabilityPreOrderCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .endAppAvailabilityPreOrders

        public var relationships: Relationships

        public init(
            type: `Type` = .endAppAvailabilityPreOrders,
            relationships: Relationships
        ) {
            self.type = type
            self.relationships = relationships
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case relationships
        }
    }
}

extension EndAppAvailabilityPreOrderCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case endAppAvailabilityPreOrders
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var territoryAvailabilities: TerritoryAvailabilities

        public init(territoryAvailabilities: TerritoryAvailabilities) {
            self.territoryAvailabilities = territoryAvailabilities
        }

        private enum CodingKeys: String, CodingKey {
            case territoryAvailabilities
        }
    }
}

extension EndAppAvailabilityPreOrderCreateRequest.DataValue.Relationships {
    public struct TerritoryAvailabilities: Hashable, Codable, Sendable {
        public var data: [DataValue]

        public init(data: [DataValue]) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension EndAppAvailabilityPreOrderCreateRequest.DataValue.Relationships.TerritoryAvailabilities {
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

extension EndAppAvailabilityPreOrderCreateRequest.DataValue.Relationships.TerritoryAvailabilities.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case territoryAvailabilities
    }
}
