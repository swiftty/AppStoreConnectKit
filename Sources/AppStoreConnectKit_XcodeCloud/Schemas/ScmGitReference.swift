import Foundation
import AppStoreConnectKit_Core

public struct ScmGitReference: Hashable, Codable, Sendable {
    public var type: `Type` = .scmGitReferences

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .scmGitReferences,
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

extension ScmGitReference {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case scmGitReferences
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String?

        public var canonicalName: String?

        public var isDeleted: Bool?

        public var kind: CiGitRefKind?

        public init(
            name: String? = nil,
            canonicalName: String? = nil,
            isDeleted: Bool? = nil,
            kind: CiGitRefKind? = nil
        ) {
            self.name = name
            self.canonicalName = canonicalName
            self.isDeleted = isDeleted
            self.kind = kind
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case canonicalName
            case isDeleted
            case kind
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

extension ScmGitReference.Relationships {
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

extension ScmGitReference.Relationships.Repository {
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

extension ScmGitReference.Relationships.Repository.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case scmRepositories
    }
}
