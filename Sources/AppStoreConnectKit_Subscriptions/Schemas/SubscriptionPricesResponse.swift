import Foundation
import AppStoreConnectKit_Core

public struct SubscriptionPricesResponse: Hashable, Codable, Sendable {
    public var data: [SubscriptionPrice]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [SubscriptionPrice],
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

extension SubscriptionPricesResponse {
    public enum Included: Hashable, Codable, Sendable {
        case subscriptionPricePoint(SubscriptionPricePoint)

        case subscriptionPriceTier(SubscriptionPriceTier)

        case territory(Territory)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .subscriptionPricePoint(try SubscriptionPricePoint(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .subscriptionPriceTier(try SubscriptionPriceTier(from: decoder))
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
            case .subscriptionPricePoint(let value):
                try value.encode(to: encoder)
            case .subscriptionPriceTier(let value):
                try value.encode(to: encoder)
            case .territory(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
