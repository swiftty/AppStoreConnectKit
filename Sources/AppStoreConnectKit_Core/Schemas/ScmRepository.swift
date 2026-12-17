import Foundation

public struct ScmRepository: Hashable, Codable, Sendable {
    public var type: `Type` = .scmRepositories

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .scmRepositories,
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

extension ScmRepository {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case scmRepositories
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var lastAccessedDate: String?

        public var httpCloneUrl: URL?

        public var sshCloneUrl: URL?

        public var ownerName: String?

        public var repositoryName: String?

        public init(
            lastAccessedDate: String? = nil,
            httpCloneUrl: URL? = nil,
            sshCloneUrl: URL? = nil,
            ownerName: String? = nil,
            repositoryName: String? = nil
        ) {
            self.lastAccessedDate = lastAccessedDate
            self.httpCloneUrl = httpCloneUrl
            self.sshCloneUrl = sshCloneUrl
            self.ownerName = ownerName
            self.repositoryName = repositoryName
        }

        private enum CodingKeys: String, CodingKey {
            case lastAccessedDate
            case httpCloneUrl
            case sshCloneUrl
            case ownerName
            case repositoryName
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var scmProvider: ScmProvider?

        public var defaultBranch: DefaultBranch?

        public var gitReferences: GitReferences?

        public var pullRequests: PullRequests?

        public init(
            scmProvider: ScmProvider? = nil,
            defaultBranch: DefaultBranch? = nil,
            gitReferences: GitReferences? = nil,
            pullRequests: PullRequests? = nil
        ) {
            self.scmProvider = scmProvider
            self.defaultBranch = defaultBranch
            self.gitReferences = gitReferences
            self.pullRequests = pullRequests
        }

        private enum CodingKeys: String, CodingKey {
            case scmProvider
            case defaultBranch
            case gitReferences
            case pullRequests
        }
    }
}

extension ScmRepository.Relationships {
    public struct ScmProvider: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct DefaultBranch: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct GitReferences: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }

    public struct PullRequests: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }
}

extension ScmRepository.Relationships.ScmProvider {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .scmProviders

        public var id: String

        public init(
            type: `Type` = .scmProviders,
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

extension ScmRepository.Relationships.ScmProvider.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case scmProviders
    }
}

extension ScmRepository.Relationships.DefaultBranch {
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

extension ScmRepository.Relationships.DefaultBranch.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case scmGitReferences
    }
}
