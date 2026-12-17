import Foundation
import AppStoreConnectKit_Core

public struct ScmRepositoriesResponse: Hashable, Codable, Sendable {
    public var data: [ScmRepository]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [ScmRepository],
        included: [Included]? = nil,
        links: PagedDocumentLinks,
        meta: PagingInformation? = nil
    ) {
        self.data = data
        self.included = included
        self.links = links
        self.meta = meta
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case included
        case links
        case meta
    }
}

extension ScmRepositoriesResponse {
    public enum Included: Hashable, Codable, Sendable {
        case scmGitReference(ScmGitReference)

        case scmProvider(ScmProvider)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .scmGitReference(try ScmGitReference(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .scmProvider(try ScmProvider(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .scmGitReference(let value):
                try value.encode(to: encoder)
            case .scmProvider(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
