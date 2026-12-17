import Foundation

public struct AnalyticsReport: Hashable, Codable, Sendable {
    public var type: `Type` = .analyticsReports

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .analyticsReports,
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

extension AnalyticsReport {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case analyticsReports
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String?

        public var category: Category?

        public init(
            name: String? = nil,
            category: Category? = nil
        ) {
            self.name = name
            self.category = category
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case category
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var instances: Instances?

        public init(instances: Instances? = nil) {
            self.instances = instances
        }

        private enum CodingKeys: String, CodingKey {
            case instances
        }
    }
}

extension AnalyticsReport.Attributes {
    public struct Category: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var appUsage: Self { Self(rawValue: "APP_USAGE") }
        public static var appStoreEngagement: Self { Self(rawValue: "APP_STORE_ENGAGEMENT") }
        public static var commerce: Self { Self(rawValue: "COMMERCE") }
        public static var frameworkUsage: Self { Self(rawValue: "FRAMEWORK_USAGE") }
        public static var performance: Self { Self(rawValue: "PERFORMANCE") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension AnalyticsReport.Relationships {
    public struct Instances: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }
}
