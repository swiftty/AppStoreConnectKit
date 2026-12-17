import Foundation
import AppStoreConnectKit_Core

public struct CiBuildAction: Hashable, Codable, Sendable {
    public var type: `Type` = .ciBuildActions

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .ciBuildActions,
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

extension CiBuildAction {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case ciBuildActions
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String?

        public var actionType: CiActionType?

        public var startedDate: String?

        public var finishedDate: String?

        public var issueCounts: CiIssueCounts?

        public var executionProgress: CiExecutionProgress?

        public var completionStatus: CiCompletionStatus?

        public var isRequiredToPass: Bool?

        public init(
            name: String? = nil,
            actionType: CiActionType? = nil,
            startedDate: String? = nil,
            finishedDate: String? = nil,
            issueCounts: CiIssueCounts? = nil,
            executionProgress: CiExecutionProgress? = nil,
            completionStatus: CiCompletionStatus? = nil,
            isRequiredToPass: Bool? = nil
        ) {
            self.name = name
            self.actionType = actionType
            self.startedDate = startedDate
            self.finishedDate = finishedDate
            self.issueCounts = issueCounts
            self.executionProgress = executionProgress
            self.completionStatus = completionStatus
            self.isRequiredToPass = isRequiredToPass
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case actionType
            case startedDate
            case finishedDate
            case issueCounts
            case executionProgress
            case completionStatus
            case isRequiredToPass
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var buildRun: BuildRun?

        public var artifacts: Artifacts?

        public var issues: Issues?

        public var testResults: TestResults?

        public init(
            buildRun: BuildRun? = nil,
            artifacts: Artifacts? = nil,
            issues: Issues? = nil,
            testResults: TestResults? = nil
        ) {
            self.buildRun = buildRun
            self.artifacts = artifacts
            self.issues = issues
            self.testResults = testResults
        }

        private enum CodingKeys: String, CodingKey {
            case buildRun
            case artifacts
            case issues
            case testResults
        }
    }
}

extension CiBuildAction.Relationships {
    public struct BuildRun: Hashable, Codable, Sendable {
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

    public struct Artifacts: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }

    public struct Issues: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }

    public struct TestResults: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }
}

extension CiBuildAction.Relationships.BuildRun {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .ciBuildRuns

        public var id: String

        public init(
            type: `Type` = .ciBuildRuns,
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

extension CiBuildAction.Relationships.BuildRun.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case ciBuildRuns
    }
}
