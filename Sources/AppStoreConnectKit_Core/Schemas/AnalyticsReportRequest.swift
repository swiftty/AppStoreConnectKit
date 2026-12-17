import Foundation

public struct AnalyticsReportRequest: Hashable, Codable, Sendable {
    public var type: `Type` = .analyticsReportRequests

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .analyticsReportRequests,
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

extension AnalyticsReportRequest {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case analyticsReportRequests
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var accessType: AccessType?

        public var stoppedDueToInactivity: Bool?

        public init(
            accessType: AccessType? = nil,
            stoppedDueToInactivity: Bool? = nil
        ) {
            self.accessType = accessType
            self.stoppedDueToInactivity = stoppedDueToInactivity
        }

        private enum CodingKeys: String, CodingKey {
            case accessType
            case stoppedDueToInactivity
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var reports: Reports?

        public init(reports: Reports? = nil) {
            self.reports = reports
        }

        private enum CodingKeys: String, CodingKey {
            case reports
        }
    }
}

extension AnalyticsReportRequest.Attributes {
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

extension AnalyticsReportRequest.Relationships {
    public struct Reports: Hashable, Codable, Sendable {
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

extension AnalyticsReportRequest.Relationships.Reports {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .analyticsReports

        public var id: String

        public init(
            type: `Type` = .analyticsReports,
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

extension AnalyticsReportRequest.Relationships.Reports.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case analyticsReports
    }
}
