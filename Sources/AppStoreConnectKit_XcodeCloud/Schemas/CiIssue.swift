import Foundation
import AppStoreConnectKit_Core

public struct CiIssue: Hashable, Codable, Sendable {
    public var type: `Type` = .ciIssues

    public var id: String

    public var attributes: Attributes?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .ciIssues,
        id: String,
        attributes: Attributes? = nil,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.attributes = attributes
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case attributes
        case links
    }
}

extension CiIssue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case ciIssues
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var issueType: IssueType?

        public var message: String?

        public var fileSource: FileLocation?

        public var category: String?

        public init(
            issueType: IssueType? = nil,
            message: String? = nil,
            fileSource: FileLocation? = nil,
            category: String? = nil
        ) {
            self.issueType = issueType
            self.message = message
            self.fileSource = fileSource
            self.category = category
        }

        private enum CodingKeys: String, CodingKey {
            case issueType
            case message
            case fileSource
            case category
        }
    }
}

extension CiIssue.Attributes {
    public struct IssueType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var analyzerWarning: Self { Self(rawValue: "ANALYZER_WARNING") }
        public static var error: Self { Self(rawValue: "ERROR") }
        public static var testFailure: Self { Self(rawValue: "TEST_FAILURE") }
        public static var warning: Self { Self(rawValue: "WARNING") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}
