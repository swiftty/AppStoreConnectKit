import Foundation
import AppStoreConnectKit_Core

public struct SubscriptionOfferCodesResponse: Hashable, Codable, Sendable {
    public var data: [SubscriptionOfferCode]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [SubscriptionOfferCode],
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

extension SubscriptionOfferCodesResponse {
    public enum Included: Hashable, Codable, Sendable {
        case subscriptionOfferCodeCustomCode(SubscriptionOfferCodeCustomCode)

        case subscriptionOfferCodeOneTimeUseCode(SubscriptionOfferCodeOneTimeUseCode)

        case subscriptionOfferCodePrice(SubscriptionOfferCodePrice)

        case subscription(Subscription)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .subscriptionOfferCodeCustomCode(try SubscriptionOfferCodeCustomCode(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .subscriptionOfferCodeOneTimeUseCode(try SubscriptionOfferCodeOneTimeUseCode(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .subscriptionOfferCodePrice(try SubscriptionOfferCodePrice(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .subscription(try Subscription(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .subscriptionOfferCodeCustomCode(let value):
                try value.encode(to: encoder)
            case .subscriptionOfferCodeOneTimeUseCode(let value):
                try value.encode(to: encoder)
            case .subscriptionOfferCodePrice(let value):
                try value.encode(to: encoder)
            case .subscription(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
