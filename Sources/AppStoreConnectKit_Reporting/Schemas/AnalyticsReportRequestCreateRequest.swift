import Foundation

public struct AnalyticsReportRequestCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AnalyticsReportRequestCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .analyticsReportRequests

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .analyticsReportRequests,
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

extension AnalyticsReportRequestCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case analyticsReportRequests
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var accessType: AccessType

        public init(accessType: AccessType) {
            self.accessType = accessType
        }

        private enum CodingKeys: String, CodingKey {
            case accessType
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var app: App

        public init(app: App) {
            self.app = app
        }

        private enum CodingKeys: String, CodingKey {
            case app
        }
    }
}

extension AnalyticsReportRequestCreateRequest.DataValue.Attributes {
    public struct AccessType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var oneTimeSnapshot: Self { Self(rawValue: "ONE_TIME_SNAPSHOT") }
        public static var ongoing: Self { Self(rawValue: "ONGOING") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension AnalyticsReportRequestCreateRequest.DataValue.Relationships {
    public struct App: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension AnalyticsReportRequestCreateRequest.DataValue.Relationships.App {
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

extension AnalyticsReportRequestCreateRequest.DataValue.Relationships.App.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}
