import Foundation
import AppStoreConnectKit_Core

public struct InAppPurchasePriceScheduleCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public var included: [Included]?

    public init(
        data: DataValue,
        included: [Included]? = nil
    ) {
        self.data = data
        self.included = included
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case included
    }
}

extension InAppPurchasePriceScheduleCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .inAppPurchasePriceSchedules

        public var relationships: Relationships

        public init(
            type: `Type` = .inAppPurchasePriceSchedules,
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

    public enum Included: Hashable, Codable, Sendable {
        case inAppPurchasePriceInlineCreate(InAppPurchasePriceInlineCreate)

        case territoryInlineCreate(TerritoryInlineCreate)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .inAppPurchasePriceInlineCreate(try InAppPurchasePriceInlineCreate(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .territoryInlineCreate(try TerritoryInlineCreate(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .inAppPurchasePriceInlineCreate(let value):
                try value.encode(to: encoder)
            case .territoryInlineCreate(let value):
                try value.encode(to: encoder)
            }
        }
    }
}

extension InAppPurchasePriceScheduleCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchasePriceSchedules
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var inAppPurchase: InAppPurchase

        public var baseTerritory: BaseTerritory

        public var manualPrices: ManualPrices

        public init(
            inAppPurchase: InAppPurchase,
            baseTerritory: BaseTerritory,
            manualPrices: ManualPrices
        ) {
            self.inAppPurchase = inAppPurchase
            self.baseTerritory = baseTerritory
            self.manualPrices = manualPrices
        }

        private enum CodingKeys: String, CodingKey {
            case inAppPurchase
            case baseTerritory
            case manualPrices
        }
    }
}

extension InAppPurchasePriceScheduleCreateRequest.DataValue.Relationships {
    public struct InAppPurchase: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct BaseTerritory: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct ManualPrices: Hashable, Codable, Sendable {
        public var data: [DataValue]

        public init(data: [DataValue]) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension InAppPurchasePriceScheduleCreateRequest.DataValue.Relationships.InAppPurchase {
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

extension InAppPurchasePriceScheduleCreateRequest.DataValue.Relationships.InAppPurchase.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchases
    }
}

extension InAppPurchasePriceScheduleCreateRequest.DataValue.Relationships.BaseTerritory {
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

extension InAppPurchasePriceScheduleCreateRequest.DataValue.Relationships.BaseTerritory.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case territories
    }
}

extension InAppPurchasePriceScheduleCreateRequest.DataValue.Relationships.ManualPrices {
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

extension InAppPurchasePriceScheduleCreateRequest.DataValue.Relationships.ManualPrices.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchasePrices
    }
}
