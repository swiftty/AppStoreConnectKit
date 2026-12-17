import Foundation
import AppStoreConnectKit_Core

public struct CiProductsResponse: Hashable, Codable, Sendable {
    public var data: [CiProduct]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [CiProduct],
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

extension CiProductsResponse {
    public enum Included: Hashable, Codable, Sendable {
        case app(App)

        case bundleId(BundleId)

        case scmRepository(ScmRepository)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .app(try App(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .bundleId(try BundleId(from: decoder))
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
            case .app(let value):
                try value.encode(to: encoder)
            case .bundleId(let value):
                try value.encode(to: encoder)
            case .scmRepository(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
