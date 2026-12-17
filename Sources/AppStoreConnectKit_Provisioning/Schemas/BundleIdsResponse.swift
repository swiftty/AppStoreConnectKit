import Foundation
import AppStoreConnectKit_Core

public struct BundleIdsResponse: Hashable, Codable, Sendable {
    public var data: [BundleId]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [BundleId],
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

extension BundleIdsResponse {
    public enum Included: Hashable, Codable, Sendable {
        case app(App)

        case bundleIdCapability(BundleIdCapability)

        case profile(Profile)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .app(try App(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .bundleIdCapability(try BundleIdCapability(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .profile(try Profile(from: decoder))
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
            case .bundleIdCapability(let value):
                try value.encode(to: encoder)
            case .profile(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
