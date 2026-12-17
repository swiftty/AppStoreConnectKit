import Foundation
import AppStoreConnectKit_Core

public struct TerritoryAgeRating: Hashable, Codable, Sendable {
    public var type: `Type` = .territoryAgeRatings

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .territoryAgeRatings,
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

extension TerritoryAgeRating {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case territoryAgeRatings
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var appStoreAgeRating: AppStoreAgeRating?

        public init(appStoreAgeRating: AppStoreAgeRating? = nil) {
            self.appStoreAgeRating = appStoreAgeRating
        }

        private enum CodingKeys: String, CodingKey {
            case appStoreAgeRating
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

extension TerritoryAgeRating.Relationships {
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

extension TerritoryAgeRating.Relationships.Territory {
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

extension TerritoryAgeRating.Relationships.Territory.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case territories
    }
}
