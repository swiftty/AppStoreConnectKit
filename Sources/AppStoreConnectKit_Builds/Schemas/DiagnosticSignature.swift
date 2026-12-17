import Foundation
import AppStoreConnectKit_Core

public struct DiagnosticSignature: Hashable, Codable, Sendable {
    public var type: `Type` = .diagnosticSignatures

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .diagnosticSignatures,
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

extension DiagnosticSignature {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case diagnosticSignatures
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var diagnosticType: DiagnosticType?

        public var signature: String?

        public var weight: Double?

        public var insight: DiagnosticInsight?

        public init(
            diagnosticType: DiagnosticType? = nil,
            signature: String? = nil,
            weight: Double? = nil,
            insight: DiagnosticInsight? = nil
        ) {
            self.diagnosticType = diagnosticType
            self.signature = signature
            self.weight = weight
            self.insight = insight
        }

        private enum CodingKeys: String, CodingKey {
            case diagnosticType
            case signature
            case weight
            case insight
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var logs: Logs?

        public init(logs: Logs? = nil) {
            self.logs = logs
        }

        private enum CodingKeys: String, CodingKey {
            case logs
        }
    }
}

extension DiagnosticSignature.Attributes {
    public struct DiagnosticType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var diskWrites: Self { Self(rawValue: "DISK_WRITES") }
        public static var hangs: Self { Self(rawValue: "HANGS") }
        public static var launches: Self { Self(rawValue: "LAUNCHES") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension DiagnosticSignature.Relationships {
    public struct Logs: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }
}
