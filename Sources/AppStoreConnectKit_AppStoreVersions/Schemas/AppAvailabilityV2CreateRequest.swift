import Foundation

public struct AppAvailabilityV2CreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public var included: [TerritoryAvailabilityInlineCreate]?

    public init(
        data: DataValue,
        included: [TerritoryAvailabilityInlineCreate]? = nil
    ) {
        self.data = data
        self.included = included
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case included
    }
}

extension AppAvailabilityV2CreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appAvailabilities

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .appAvailabilities,
            attributes: Attributes,
            relationships: Relationships
        ) {
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case attributes
            case relationships
        }
    }
}

extension AppAvailabilityV2CreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appAvailabilities
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var availableInNewTerritories: Bool

        public init(availableInNewTerritories: Bool) {
            self.availableInNewTerritories = availableInNewTerritories
        }

        private enum CodingKeys: String, CodingKey {
            case availableInNewTerritories
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var app: App

        public var territoryAvailabilities: TerritoryAvailabilities

        public init(
            app: App,
            territoryAvailabilities: TerritoryAvailabilities
        ) {
            self.app = app
            self.territoryAvailabilities = territoryAvailabilities
        }

        private enum CodingKeys: String, CodingKey {
            case app
            case territoryAvailabilities
        }
    }
}

extension AppAvailabilityV2CreateRequest.DataValue.Relationships {
    public struct App: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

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

extension AppAvailabilityV2CreateRequest.DataValue.Relationships.App {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .apps

        public var id: String

        public init(
            type: `Type` = .apps,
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

extension AppAvailabilityV2CreateRequest.DataValue.Relationships.App.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}

extension AppAvailabilityV2CreateRequest.DataValue.Relationships.TerritoryAvailabilities {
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

extension AppAvailabilityV2CreateRequest.DataValue.Relationships.TerritoryAvailabilities.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case territoryAvailabilities
    }
}
