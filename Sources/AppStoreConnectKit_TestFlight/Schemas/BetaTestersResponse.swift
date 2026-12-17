import Foundation
import AppStoreConnectKit_Core

public struct BetaTestersResponse: Hashable, Codable, Sendable {
    public var data: [BetaTester]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [BetaTester],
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

extension BetaTestersResponse {
    public enum Included: Hashable, Codable, Sendable {
        case app(App)

        case betaGroup(BetaGroup)

        case build(Build)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .app(try App(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .betaGroup(try BetaGroup(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .build(try Build(from: decoder))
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
            case .betaGroup(let value):
                try value.encode(to: encoder)
            case .build(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
