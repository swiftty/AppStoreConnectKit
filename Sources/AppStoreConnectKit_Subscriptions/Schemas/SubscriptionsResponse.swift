import Foundation
import AppStoreConnectKit_Core

public struct SubscriptionsResponse: Hashable, Codable, Sendable {
    public var data: [Subscription]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [Subscription],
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

extension SubscriptionsResponse {
    public enum Included: Hashable, Codable, Sendable {
        case promotedPurchase(PromotedPurchase)

        case retentionMessage(RetentionMessage)

        case retentionOffer(RetentionOffer)

        case subscriptionAppStoreReviewScreenshot(SubscriptionAppStoreReviewScreenshot)

        case subscriptionAvailability(SubscriptionAvailability)

        case subscriptionGroup(SubscriptionGroup)

        case subscriptionImage(SubscriptionImage)

        case subscriptionIntroductoryOffer(SubscriptionIntroductoryOffer)

        case subscriptionLocalization(SubscriptionLocalization)

        case subscriptionOfferCode(SubscriptionOfferCode)

        case subscriptionPlanAvailability(SubscriptionPlanAvailability)

        case subscriptionPriceTier(SubscriptionPriceTier)

        case subscriptionPrice(SubscriptionPrice)

        case subscriptionPromotionalOffer(SubscriptionPromotionalOffer)

        case subscriptionVersion(SubscriptionVersion)

        case winBackOffer(WinBackOffer)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .promotedPurchase(try PromotedPurchase(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .retentionMessage(try RetentionMessage(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .retentionOffer(try RetentionOffer(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .subscriptionAppStoreReviewScreenshot(try SubscriptionAppStoreReviewScreenshot(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .subscriptionAvailability(try SubscriptionAvailability(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .subscriptionGroup(try SubscriptionGroup(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .subscriptionImage(try SubscriptionImage(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .subscriptionIntroductoryOffer(try SubscriptionIntroductoryOffer(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .subscriptionLocalization(try SubscriptionLocalization(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .subscriptionOfferCode(try SubscriptionOfferCode(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .subscriptionPlanAvailability(try SubscriptionPlanAvailability(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .subscriptionPriceTier(try SubscriptionPriceTier(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .subscriptionPrice(try SubscriptionPrice(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .subscriptionPromotionalOffer(try SubscriptionPromotionalOffer(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .subscriptionVersion(try SubscriptionVersion(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .winBackOffer(try WinBackOffer(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .promotedPurchase(let value):
                try value.encode(to: encoder)
            case .retentionMessage(let value):
                try value.encode(to: encoder)
            case .retentionOffer(let value):
                try value.encode(to: encoder)
            case .subscriptionAppStoreReviewScreenshot(let value):
                try value.encode(to: encoder)
            case .subscriptionAvailability(let value):
                try value.encode(to: encoder)
            case .subscriptionGroup(let value):
                try value.encode(to: encoder)
            case .subscriptionImage(let value):
                try value.encode(to: encoder)
            case .subscriptionIntroductoryOffer(let value):
                try value.encode(to: encoder)
            case .subscriptionLocalization(let value):
                try value.encode(to: encoder)
            case .subscriptionOfferCode(let value):
                try value.encode(to: encoder)
            case .subscriptionPlanAvailability(let value):
                try value.encode(to: encoder)
            case .subscriptionPriceTier(let value):
                try value.encode(to: encoder)
            case .subscriptionPrice(let value):
                try value.encode(to: encoder)
            case .subscriptionPromotionalOffer(let value):
                try value.encode(to: encoder)
            case .subscriptionVersion(let value):
                try value.encode(to: encoder)
            case .winBackOffer(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
