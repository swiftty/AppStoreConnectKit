import Foundation
import AppStoreConnectKit_Core

public struct AppPriceV2: Hashable, Codable, Sendable {
    public var type: `Type` = .appPrices

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .appPrices,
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

extension AppPriceV2 {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appPrices
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var manual: Bool?

        public var startDate: String?

        public var endDate: String?

        public init(
            manual: Bool? = nil,
            startDate: String? = nil,
            endDate: String? = nil
        ) {
            self.manual = manual
            self.startDate = startDate
            self.endDate = endDate
        }

        private enum CodingKeys: String, CodingKey {
            case manual
            case startDate
            case endDate
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var appPricePoint: AppPricePoint?

        public var territory: Territory?

        public init(
            appPricePoint: AppPricePoint? = nil,
            territory: Territory? = nil
        ) {
            self.appPricePoint = appPricePoint
            self.territory = territory
        }

        private enum CodingKeys: String, CodingKey {
            case appPricePoint
            case territory
        }
    }
}

extension AppPriceV2.Relationships {
    public struct AppPricePoint: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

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

extension AppPriceV2.Relationships.AppPricePoint {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appPricePoints

        public var id: String

        public init(
            type: `Type` = .appPricePoints,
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

extension AppPriceV2.Relationships.AppPricePoint.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appPricePoints
    }
}

extension AppPriceV2.Relationships.Territory {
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

extension AppPriceV2.Relationships.Territory.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case territories
    }
}
