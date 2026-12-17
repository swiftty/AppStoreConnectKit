import Foundation
import AppStoreConnectKit_Core

public struct InAppPurchasesV2Response: Hashable, Codable, Sendable {
    public var data: [InAppPurchaseV2]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [InAppPurchaseV2],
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

extension InAppPurchasesV2Response {
    public enum Included: Hashable, Codable, Sendable {
        case inAppPurchaseAppStoreReviewScreenshot(InAppPurchaseAppStoreReviewScreenshot)

        case inAppPurchaseAvailability(InAppPurchaseAvailability)

        case inAppPurchaseContent(InAppPurchaseContent)

        case inAppPurchaseImage(InAppPurchaseImage)

        case inAppPurchaseLocalization(InAppPurchaseLocalization)

        case inAppPurchaseOfferCode(InAppPurchaseOfferCode)

        case inAppPurchasePricePoint(InAppPurchasePricePoint)

        case inAppPurchasePriceSchedule(InAppPurchasePriceSchedule)

        case inAppPurchaseVersion(InAppPurchaseVersion)

        case promotedPurchase(PromotedPurchase)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .inAppPurchaseAppStoreReviewScreenshot(try InAppPurchaseAppStoreReviewScreenshot(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .inAppPurchaseAvailability(try InAppPurchaseAvailability(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .inAppPurchaseContent(try InAppPurchaseContent(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .inAppPurchaseImage(try InAppPurchaseImage(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .inAppPurchaseLocalization(try InAppPurchaseLocalization(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .inAppPurchaseOfferCode(try InAppPurchaseOfferCode(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .inAppPurchasePricePoint(try InAppPurchasePricePoint(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .inAppPurchasePriceSchedule(try InAppPurchasePriceSchedule(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .inAppPurchaseVersion(try InAppPurchaseVersion(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .promotedPurchase(try PromotedPurchase(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .inAppPurchaseAppStoreReviewScreenshot(let value):
                try value.encode(to: encoder)
            case .inAppPurchaseAvailability(let value):
                try value.encode(to: encoder)
            case .inAppPurchaseContent(let value):
                try value.encode(to: encoder)
            case .inAppPurchaseImage(let value):
                try value.encode(to: encoder)
            case .inAppPurchaseLocalization(let value):
                try value.encode(to: encoder)
            case .inAppPurchaseOfferCode(let value):
                try value.encode(to: encoder)
            case .inAppPurchasePricePoint(let value):
                try value.encode(to: encoder)
            case .inAppPurchasePriceSchedule(let value):
                try value.encode(to: encoder)
            case .inAppPurchaseVersion(let value):
                try value.encode(to: encoder)
            case .promotedPurchase(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
