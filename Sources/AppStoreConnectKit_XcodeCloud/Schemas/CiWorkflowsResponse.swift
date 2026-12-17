import Foundation
import AppStoreConnectKit_Core

public struct CiWorkflowsResponse: Hashable, Codable, Sendable {
    public var data: [CiWorkflow]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [CiWorkflow],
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

extension CiWorkflowsResponse {
    public enum Included: Hashable, Codable, Sendable {
        case ciMacOsVersion(CiMacOsVersion)

        case ciProduct(CiProduct)

        case ciXcodeVersion(CiXcodeVersion)

        case scmRepository(ScmRepository)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .ciMacOsVersion(try CiMacOsVersion(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .ciProduct(try CiProduct(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .ciXcodeVersion(try CiXcodeVersion(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .scmRepository(try ScmRepository(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .ciMacOsVersion(let value):
                try value.encode(to: encoder)
            case .ciProduct(let value):
                try value.encode(to: encoder)
            case .ciXcodeVersion(let value):
                try value.encode(to: encoder)
            case .scmRepository(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
