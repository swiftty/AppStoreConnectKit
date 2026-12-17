import Foundation
import AppStoreConnectKit_Core

public struct CiBuildRun: Hashable, Codable, Sendable {
    public var type: `Type` = .ciBuildRuns

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .ciBuildRuns,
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

extension CiBuildRun {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case ciBuildRuns
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var number: Int?

        public var createdDate: String?

        public var startedDate: String?

        public var finishedDate: String?

        public var sourceCommit: SourceCommit?

        public var destinationCommit: DestinationCommit?

        public var isPullRequestBuild: Bool?

        public var issueCounts: CiIssueCounts?

        public var executionProgress: CiExecutionProgress?

        public var completionStatus: CiCompletionStatus?

        public var startReason: StartReason?

        public var cancelReason: CancelReason?

        public init(
            number: Int? = nil,
            createdDate: String? = nil,
            startedDate: String? = nil,
            finishedDate: String? = nil,
            sourceCommit: SourceCommit? = nil,
            destinationCommit: DestinationCommit? = nil,
            isPullRequestBuild: Bool? = nil,
            issueCounts: CiIssueCounts? = nil,
            executionProgress: CiExecutionProgress? = nil,
            completionStatus: CiCompletionStatus? = nil,
            startReason: StartReason? = nil,
            cancelReason: CancelReason? = nil
        ) {
            self.number = number
            self.createdDate = createdDate
            self.startedDate = startedDate
            self.finishedDate = finishedDate
            self.sourceCommit = sourceCommit
            self.destinationCommit = destinationCommit
            self.isPullRequestBuild = isPullRequestBuild
            self.issueCounts = issueCounts
            self.executionProgress = executionProgress
            self.completionStatus = completionStatus
            self.startReason = startReason
            self.cancelReason = cancelReason
        }

        private enum CodingKeys: String, CodingKey {
            case number
            case createdDate
            case startedDate
            case finishedDate
            case sourceCommit
            case destinationCommit
            case isPullRequestBuild
            case issueCounts
            case executionProgress
            case completionStatus
            case startReason
            case cancelReason
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var builds: Builds?

        public var workflow: Workflow?

        public var product: Product?

        public var sourceBranchOrTag: SourceBranchOrTag?

        public var destinationBranch: DestinationBranch?

        public var actions: Actions?

        public var pullRequest: PullRequest?

        public init(
            builds: Builds? = nil,
            workflow: Workflow? = nil,
            product: Product? = nil,
            sourceBranchOrTag: SourceBranchOrTag? = nil,
            destinationBranch: DestinationBranch? = nil,
            actions: Actions? = nil,
            pullRequest: PullRequest? = nil
        ) {
            self.builds = builds
            self.workflow = workflow
            self.product = product
            self.sourceBranchOrTag = sourceBranchOrTag
            self.destinationBranch = destinationBranch
            self.actions = actions
            self.pullRequest = pullRequest
        }

        private enum CodingKeys: String, CodingKey {
            case builds
            case workflow
            case product
            case sourceBranchOrTag
            case destinationBranch
            case actions
            case pullRequest
        }
    }
}

extension CiBuildRun.Attributes {
    public struct SourceCommit: Hashable, Codable, Sendable {
        public var commitSha: String?

        public var message: String?

        public var author: CiGitUser?

        public var committer: CiGitUser?

        public var webUrl: URL?

        public init(
            commitSha: String? = nil,
            message: String? = nil,
            author: CiGitUser? = nil,
            committer: CiGitUser? = nil,
            webUrl: URL? = nil
        ) {
            self.commitSha = commitSha
            self.message = message
            self.author = author
            self.committer = committer
            self.webUrl = webUrl
        }

        private enum CodingKeys: String, CodingKey {
            case commitSha
            case message
            case author
            case committer
            case webUrl
        }
    }

    public struct DestinationCommit: Hashable, Codable, Sendable {
        public var commitSha: String?

        public var message: String?

        public var author: CiGitUser?

        public var committer: CiGitUser?

        public var webUrl: URL?

        public init(
            commitSha: String? = nil,
            message: String? = nil,
            author: CiGitUser? = nil,
            committer: CiGitUser? = nil,
            webUrl: URL? = nil
        ) {
            self.commitSha = commitSha
            self.message = message
            self.author = author
            self.committer = committer
            self.webUrl = webUrl
        }

        private enum CodingKeys: String, CodingKey {
            case commitSha
            case message
            case author
            case committer
            case webUrl
        }
    }

    public struct StartReason: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var gitRefChange: Self { Self(rawValue: "GIT_REF_CHANGE") }
        public static var manual: Self { Self(rawValue: "MANUAL") }
        public static var manualRebuild: Self { Self(rawValue: "MANUAL_REBUILD") }
        public static var pullRequestOpen: Self { Self(rawValue: "PULL_REQUEST_OPEN") }
        public static var pullRequestUpdate: Self { Self(rawValue: "PULL_REQUEST_UPDATE") }
        public static var schedule: Self { Self(rawValue: "SCHEDULE") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }

    public struct CancelReason: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var automaticallyByNewerBuild: Self { Self(rawValue: "AUTOMATICALLY_BY_NEWER_BUILD") }
        public static var manuallyByUser: Self { Self(rawValue: "MANUALLY_BY_USER") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension CiBuildRun.Relationships {
    public struct Builds: Hashable, Codable, Sendable {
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

    public struct Workflow: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Product: Hashable, Codable, Sendable {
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

    public struct DestinationBranch: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Actions: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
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

extension CiBuildRun.Relationships.Builds {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .builds

        public var id: String

        public init(
            type: `Type` = .builds,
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

extension CiBuildRun.Relationships.Builds.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case builds
    }
}

extension CiBuildRun.Relationships.Workflow {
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

extension CiBuildRun.Relationships.Workflow.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case ciWorkflows
    }
}

extension CiBuildRun.Relationships.Product {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .ciProducts

        public var id: String

        public init(
            type: `Type` = .ciProducts,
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

extension CiBuildRun.Relationships.Product.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case ciProducts
    }
}

extension CiBuildRun.Relationships.SourceBranchOrTag {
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

extension CiBuildRun.Relationships.SourceBranchOrTag.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case scmGitReferences
    }
}

extension CiBuildRun.Relationships.DestinationBranch {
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

extension CiBuildRun.Relationships.DestinationBranch.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case scmGitReferences
    }
}

extension CiBuildRun.Relationships.PullRequest {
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

extension CiBuildRun.Relationships.PullRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case scmPullRequests
    }
}
