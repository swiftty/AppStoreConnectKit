import Foundation
import AppStoreConnectKit_Core

public struct InAppPurchaseOfferCodesResponse: Hashable, Codable, Sendable {
    public var data: [InAppPurchaseOfferCode]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [InAppPurchaseOfferCode],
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

extension InAppPurchaseOfferCodesResponse {
    public enum Included: Hashable, Codable, Sendable {
        case inAppPurchaseOfferCodeCustomCode(InAppPurchaseOfferCodeCustomCode)

        case inAppPurchaseOfferCodeOneTimeUseCode(InAppPurchaseOfferCodeOneTimeUseCode)

        case inAppPurchaseOfferPrice(InAppPurchaseOfferPrice)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .inAppPurchaseOfferCodeCustomCode(try InAppPurchaseOfferCodeCustomCode(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .inAppPurchaseOfferCodeOneTimeUseCode(try InAppPurchaseOfferCodeOneTimeUseCode(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .inAppPurchaseOfferPrice(try InAppPurchaseOfferPrice(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .inAppPurchaseOfferCodeCustomCode(let value):
                try value.encode(to: encoder)
            case .inAppPurchaseOfferCodeOneTimeUseCode(let value):
                try value.encode(to: encoder)
            case .inAppPurchaseOfferPrice(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
