import Foundation
import AppStoreConnectKit_Core

public struct AppPriceScheduleCreateRequest: Hashable, Codable, Sendable {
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

extension AppPriceScheduleCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appPriceSchedules

        public var relationships: Relationships

        public init(
            type: `Type` = .appPriceSchedules,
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
        case appPriceV2InlineCreate(AppPriceV2InlineCreate)

        case territoryInlineCreate(TerritoryInlineCreate)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .appPriceV2InlineCreate(try AppPriceV2InlineCreate(from: decoder))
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
            case .appPriceV2InlineCreate(let value):
                try value.encode(to: encoder)
            case .territoryInlineCreate(let value):
                try value.encode(to: encoder)
            }
        }
    }
}

extension AppPriceScheduleCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appPriceSchedules
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var app: App

        public var baseTerritory: BaseTerritory

        public var manualPrices: ManualPrices

        public init(
            app: App,
            baseTerritory: BaseTerritory,
            manualPrices: ManualPrices
        ) {
            self.app = app
            self.baseTerritory = baseTerritory
            self.manualPrices = manualPrices
        }

        private enum CodingKeys: String, CodingKey {
            case app
            case baseTerritory
            case manualPrices
        }
    }
}

extension AppPriceScheduleCreateRequest.DataValue.Relationships {
    public struct App: Hashable, Codable, Sendable {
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

extension AppPriceScheduleCreateRequest.DataValue.Relationships.App {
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

extension AppPriceScheduleCreateRequest.DataValue.Relationships.App.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}

extension AppPriceScheduleCreateRequest.DataValue.Relationships.BaseTerritory {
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

extension AppPriceScheduleCreateRequest.DataValue.Relationships.BaseTerritory.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case territories
    }
}

extension AppPriceScheduleCreateRequest.DataValue.Relationships.ManualPrices {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appPrices

        public var id: String

        public init(
            type: `Type` = .appPrices,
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

extension AppPriceScheduleCreateRequest.DataValue.Relationships.ManualPrices.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appPrices
    }
}
