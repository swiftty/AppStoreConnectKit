import Foundation
import AppStoreConnectKit_Core

public struct ScmPullRequest: Hashable, Codable, Sendable {
    public var type: `Type` = .scmPullRequests

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .scmPullRequests,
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

extension ScmPullRequest {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case scmPullRequests
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var title: String?

        public var number: Int?

        public var webUrl: URL?

        public var sourceRepositoryOwner: String?

        public var sourceRepositoryName: String?

        public var sourceBranchName: String?

        public var destinationRepositoryOwner: String?

        public var destinationRepositoryName: String?

        public var destinationBranchName: String?

        public var isClosed: Bool?

        public var isCrossRepository: Bool?

        public init(
            title: String? = nil,
            number: Int? = nil,
            webUrl: URL? = nil,
            sourceRepositoryOwner: String? = nil,
            sourceRepositoryName: String? = nil,
            sourceBranchName: String? = nil,
            destinationRepositoryOwner: String? = nil,
            destinationRepositoryName: String? = nil,
            destinationBranchName: String? = nil,
            isClosed: Bool? = nil,
            isCrossRepository: Bool? = nil
        ) {
            self.title = title
            self.number = number
            self.webUrl = webUrl
            self.sourceRepositoryOwner = sourceRepositoryOwner
            self.sourceRepositoryName = sourceRepositoryName
            self.sourceBranchName = sourceBranchName
            self.destinationRepositoryOwner = destinationRepositoryOwner
            self.destinationRepositoryName = destinationRepositoryName
            self.destinationBranchName = destinationBranchName
            self.isClosed = isClosed
            self.isCrossRepository = isCrossRepository
        }

        private enum CodingKeys: String, CodingKey {
            case title
            case number
            case webUrl
            case sourceRepositoryOwner
            case sourceRepositoryName
            case sourceBranchName
            case destinationRepositoryOwner
            case destinationRepositoryName
            case destinationBranchName
            case isClosed
            case isCrossRepository
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var repository: Repository?

        public init(repository: Repository? = nil) {
            self.repository = repository
        }

        private enum CodingKeys: String, CodingKey {
            case repository
        }
    }
}

extension ScmPullRequest.Relationships {
    public struct Repository: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension ScmPullRequest.Relationships.Repository {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .scmRepositories

        public var id: String

        public init(
            type: `Type` = .scmRepositories,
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

extension ScmPullRequest.Relationships.Repository.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case scmRepositories
    }
}
