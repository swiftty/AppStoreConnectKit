import Foundation

public struct TerritoryAvailabilityUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension TerritoryAvailabilityUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .territoryAvailabilities

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .territoryAvailabilities,
            id: String,
            attributes: Attributes? = nil
        ) {
            self.type = type
            self.id = id
            self.attributes = attributes
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
            case attributes
        }
    }
}

extension TerritoryAvailabilityUpdateRequest.DataValue {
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
}
