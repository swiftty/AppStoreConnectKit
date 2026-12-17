import Foundation
import AppStoreConnectKit_Core

public struct AppPricesV2Response: Hashable, Codable, Sendable {
    public var data: [AppPriceV2]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [AppPriceV2],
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

extension AppPricesV2Response {
    public enum Included: Hashable, Codable, Sendable {
        case appPricePointV3(AppPricePointV3)

        case territory(Territory)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .appPricePointV3(try AppPricePointV3(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .territory(try Territory(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .appPricePointV3(let value):
                try value.encode(to: encoder)
            case .territory(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
