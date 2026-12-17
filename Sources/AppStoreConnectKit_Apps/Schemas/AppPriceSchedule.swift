import Foundation
import AppStoreConnectKit_Core

public struct AppPriceSchedule: Hashable, Codable, Sendable {
    public var type: `Type` = .appPriceSchedules

    public var id: String

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .appPriceSchedules,
        id: String,
        relationships: Relationships? = nil,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.relationships = relationships
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case relationships
        case links
    }
}

extension AppPriceSchedule {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appPriceSchedules
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var app: App?

        public var baseTerritory: BaseTerritory?

        public var manualPrices: ManualPrices?

        public var automaticPrices: AutomaticPrices?

        public init(
            app: App? = nil,
            baseTerritory: BaseTerritory? = nil,
            manualPrices: ManualPrices? = nil,
            automaticPrices: AutomaticPrices? = nil
        ) {
            self.app = app
            self.baseTerritory = baseTerritory
            self.manualPrices = manualPrices
            self.automaticPrices = automaticPrices
        }

        private enum CodingKeys: String, CodingKey {
            case app
            case baseTerritory
            case manualPrices
            case automaticPrices
        }
    }
}

extension AppPriceSchedule.Relationships {
    public struct App: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct BaseTerritory: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var data: DataValue?

        public init(
            links: RelationshipLinks? = nil,
            data: DataValue? = nil
        ) {
            self.links = links
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case data
        }
    }

    public struct ManualPrices: Hashable, Codable, Sendable {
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

    public struct AutomaticPrices: Hashable, Codable, Sendable {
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

extension AppPriceSchedule.Relationships.App {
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

extension AppPriceSchedule.Relationships.App.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}

extension AppPriceSchedule.Relationships.BaseTerritory {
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

extension AppPriceSchedule.Relationships.BaseTerritory.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case territories
    }
}

extension AppPriceSchedule.Relationships.ManualPrices {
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

extension AppPriceSchedule.Relationships.ManualPrices.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appPrices
    }
}

extension AppPriceSchedule.Relationships.AutomaticPrices {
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

extension AppPriceSchedule.Relationships.AutomaticPrices.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appPrices
    }
}
