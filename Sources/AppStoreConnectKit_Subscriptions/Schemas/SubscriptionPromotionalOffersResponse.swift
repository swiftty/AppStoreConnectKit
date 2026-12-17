import Foundation
import AppStoreConnectKit_Core

public struct SubscriptionPromotionalOffersResponse: Hashable, Codable, Sendable {
    public var data: [SubscriptionPromotionalOffer]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [SubscriptionPromotionalOffer],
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

extension SubscriptionPromotionalOffersResponse {
    public enum Included: Hashable, Codable, Sendable {
        case subscriptionPromotionalOfferPrice(SubscriptionPromotionalOfferPrice)

        case subscription(Subscription)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .subscriptionPromotionalOfferPrice(try SubscriptionPromotionalOfferPrice(from: decoder))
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
            case .subscriptionPromotionalOfferPrice(let value):
                try value.encode(to: encoder)
            case .subscription(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
