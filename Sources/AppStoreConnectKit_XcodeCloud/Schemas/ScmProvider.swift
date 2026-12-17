import Foundation
import AppStoreConnectKit_Core

public struct ScmProvider: Hashable, Codable, Sendable {
    public var type: `Type` = .scmProviders

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .scmProviders,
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

extension ScmProvider {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case scmProviders
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var scmProviderType: ScmProviderType?

        public var url: URL?

        public init(
            scmProviderType: ScmProviderType? = nil,
            url: URL? = nil
        ) {
            self.scmProviderType = scmProviderType
            self.url = url
        }

        private enum CodingKeys: String, CodingKey {
            case scmProviderType
            case url
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var repositories: Repositories?

        public init(repositories: Repositories? = nil) {
            self.repositories = repositories
        }

        private enum CodingKeys: String, CodingKey {
            case repositories
        }
    }
}

extension ScmProvider.Relationships {
    public struct Repositories: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }
}
