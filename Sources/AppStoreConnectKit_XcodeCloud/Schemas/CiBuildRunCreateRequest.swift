import Foundation

public struct CiBuildRunCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension CiBuildRunCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .ciBuildRuns

        public var attributes: Attributes?

        public var relationships: Relationships?

        public init(
            type: `Type` = .ciBuildRuns,
            attributes: Attributes? = nil,
            relationships: Relationships? = nil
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

extension CiBuildRunCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case ciBuildRuns
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var clean: Bool?

        public init(clean: Bool? = nil) {
            self.clean = clean
        }

        private enum CodingKeys: String, CodingKey {
            case clean
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var buildRun: BuildRun?

        public var workflow: Workflow?

        public var sourceBranchOrTag: SourceBranchOrTag?

        public var pullRequest: PullRequest?

        public init(
            buildRun: BuildRun? = nil,
            workflow: Workflow? = nil,
            sourceBranchOrTag: SourceBranchOrTag? = nil,
            pullRequest: PullRequest? = nil
        ) {
            self.buildRun = buildRun
            self.workflow = workflow
            self.sourceBranchOrTag = sourceBranchOrTag
            self.pullRequest = pullRequest
        }

        private enum CodingKeys: String, CodingKey {
            case buildRun
            case workflow
            case sourceBranchOrTag
            case pullRequest
        }
    }
}

extension CiBuildRunCreateRequest.DataValue.Relationships {
    public struct BuildRun: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Workflow: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct SourceBranchOrTag: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct PullRequest: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension CiBuildRunCreateRequest.DataValue.Relationships.BuildRun {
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

extension CiBuildRunCreateRequest.DataValue.Relationships.BuildRun.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case ciBuildRuns
    }
}

extension CiBuildRunCreateRequest.DataValue.Relationships.Workflow {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .ciWorkflows

        public var id: String

        public init(
            type: `Type` = .ciWorkflows,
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

extension CiBuildRunCreateRequest.DataValue.Relationships.Workflow.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case ciWorkflows
    }
}

extension CiBuildRunCreateRequest.DataValue.Relationships.SourceBranchOrTag {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .scmGitReferences

        public var id: String

        public init(
            type: `Type` = .scmGitReferences,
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

extension CiBuildRunCreateRequest.DataValue.Relationships.SourceBranchOrTag.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case scmGitReferences
    }
}

extension CiBuildRunCreateRequest.DataValue.Relationships.PullRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .scmPullRequests

        public var id: String

        public init(
            type: `Type` = .scmPullRequests,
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

extension CiBuildRunCreateRequest.DataValue.Relationships.PullRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case scmPullRequests
    }
}
