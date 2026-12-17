import Foundation

public struct SubscriptionPlanAvailabilityUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension SubscriptionPlanAvailabilityUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionPlanAvailabilities

        public var id: String

        public var attributes: Attributes?

        public var relationships: Relationships?

        public init(
            type: `Type` = .subscriptionPlanAvailabilities,
            id: String,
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
}

extension SubscriptionPlanAvailabilityUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionPlanAvailabilities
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
        public var availableTerritories: AvailableTerritories?

        public init(availableTerritories: AvailableTerritories? = nil) {
            self.availableTerritories = availableTerritories
        }

        private enum CodingKeys: String, CodingKey {
            case availableTerritories
        }
    }
}

extension SubscriptionPlanAvailabilityUpdateRequest.DataValue.Relationships {
    public struct AvailableTerritories: Hashable, Codable, Sendable {
        public var data: [DataValue]?

        public init(data: [DataValue]? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension SubscriptionPlanAvailabilityUpdateRequest.DataValue.Relationships.AvailableTerritories {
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

extension SubscriptionPlanAvailabilityUpdateRequest.DataValue.Relationships.AvailableTerritories.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case territories
    }
}
