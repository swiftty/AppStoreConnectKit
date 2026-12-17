import Foundation
import AppStoreConnectKit_Core

public struct AnalyticsReportInstance: Hashable, Codable, Sendable {
    public var type: `Type` = .analyticsReportInstances

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .analyticsReportInstances,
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

extension AnalyticsReportInstance {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case analyticsReportInstances
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var granularity: Granularity?

        public var processingDate: String?

        public init(
            granularity: Granularity? = nil,
            processingDate: String? = nil
        ) {
            self.granularity = granularity
            self.processingDate = processingDate
        }

        private enum CodingKeys: String, CodingKey {
            case granularity
            case processingDate
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var segments: Segments?

        public init(segments: Segments? = nil) {
            self.segments = segments
        }

        private enum CodingKeys: String, CodingKey {
            case segments
        }
    }
}

extension AnalyticsReportInstance.Attributes {
    public struct Granularity: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var daily: Self { Self(rawValue: "DAILY") }
        public static var weekly: Self { Self(rawValue: "WEEKLY") }
        public static var monthly: Self { Self(rawValue: "MONTHLY") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension AnalyticsReportInstance.Relationships {
    public struct Segments: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }
}
