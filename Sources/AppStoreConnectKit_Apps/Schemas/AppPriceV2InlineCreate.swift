import Foundation

public struct AppPriceV2InlineCreate: Hashable, Codable, Sendable {
    public var type: `Type` = .appPrices

    public var id: String?

    public var attributes: Attributes?

    public var relationships: Relationships?

    public init(
        type: `Type` = .appPrices,
        id: String? = nil,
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

extension AppPriceV2InlineCreate {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appPrices
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var startDate: String?

        public var endDate: String?

        public init(
            startDate: String? = nil,
            endDate: String? = nil
        ) {
            self.startDate = startDate
            self.endDate = endDate
        }

        private enum CodingKeys: String, CodingKey {
            case startDate
            case endDate
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var appPricePoint: AppPricePoint?

        public init(appPricePoint: AppPricePoint? = nil) {
            self.appPricePoint = appPricePoint
        }

        private enum CodingKeys: String, CodingKey {
            case appPricePoint
        }
    }
}

extension AppPriceV2InlineCreate.Relationships {
    public struct AppPricePoint: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension AppPriceV2InlineCreate.Relationships.AppPricePoint {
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

extension AppPriceV2InlineCreate.Relationships.AppPricePoint.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appPricePoints
    }
}
