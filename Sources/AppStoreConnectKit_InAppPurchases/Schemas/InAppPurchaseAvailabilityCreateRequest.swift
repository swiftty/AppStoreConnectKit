import Foundation

public struct InAppPurchaseAvailabilityCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension InAppPurchaseAvailabilityCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .inAppPurchaseAvailabilities

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .inAppPurchaseAvailabilities,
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

extension InAppPurchaseAvailabilityCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchaseAvailabilities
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
        public var inAppPurchase: InAppPurchase

        public var availableTerritories: AvailableTerritories

        public init(
            inAppPurchase: InAppPurchase,
            availableTerritories: AvailableTerritories
        ) {
            self.inAppPurchase = inAppPurchase
            self.availableTerritories = availableTerritories
        }

        private enum CodingKeys: String, CodingKey {
            case inAppPurchase
            case availableTerritories
        }
    }
}

extension InAppPurchaseAvailabilityCreateRequest.DataValue.Relationships {
    public struct InAppPurchase: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct AvailableTerritories: Hashable, Codable, Sendable {
        public var data: [DataValue]

        public init(data: [DataValue]) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension InAppPurchaseAvailabilityCreateRequest.DataValue.Relationships.InAppPurchase {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .inAppPurchases

        public var id: String

        public init(
            type: `Type` = .inAppPurchases,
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

extension InAppPurchaseAvailabilityCreateRequest.DataValue.Relationships.InAppPurchase.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchases
    }
}

extension InAppPurchaseAvailabilityCreateRequest.DataValue.Relationships.AvailableTerritories {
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

extension InAppPurchaseAvailabilityCreateRequest.DataValue.Relationships.AvailableTerritories.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case territories
    }
}
