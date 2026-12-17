import Foundation
import AppStoreConnectKit_Core

public struct CiBuildRunsResponse: Hashable, Codable, Sendable {
    public var data: [CiBuildRun]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [CiBuildRun],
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

extension CiBuildRunsResponse {
    public enum Included: Hashable, Codable, Sendable {
        case build(Build)

        case ciProduct(CiProduct)

        case ciWorkflow(CiWorkflow)

        case scmGitReference(ScmGitReference)

        case scmPullRequest(ScmPullRequest)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .build(try Build(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .ciProduct(try CiProduct(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .ciWorkflow(try CiWorkflow(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .scmGitReference(try ScmGitReference(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .scmPullRequest(try ScmPullRequest(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .build(let value):
                try value.encode(to: encoder)
            case .ciProduct(let value):
                try value.encode(to: encoder)
            case .ciWorkflow(let value):
                try value.encode(to: encoder)
            case .scmGitReference(let value):
                try value.encode(to: encoder)
            case .scmPullRequest(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
