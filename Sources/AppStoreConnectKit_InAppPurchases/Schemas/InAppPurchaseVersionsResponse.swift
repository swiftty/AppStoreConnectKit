import Foundation
import AppStoreConnectKit_Core

public struct InAppPurchaseVersionsResponse: Hashable, Codable, Sendable {
    public var data: [InAppPurchaseVersion]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [InAppPurchaseVersion],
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

extension InAppPurchaseVersionsResponse {
    public enum Included: Hashable, Codable, Sendable {
        case inAppPurchaseImageV2(InAppPurchaseImageV2)

        case inAppPurchaseLocalizationV2(InAppPurchaseLocalizationV2)

        case inAppPurchaseV2(InAppPurchaseV2)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .inAppPurchaseImageV2(try InAppPurchaseImageV2(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .inAppPurchaseLocalizationV2(try InAppPurchaseLocalizationV2(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .inAppPurchaseV2(try InAppPurchaseV2(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .inAppPurchaseImageV2(let value):
                try value.encode(to: encoder)
            case .inAppPurchaseLocalizationV2(let value):
                try value.encode(to: encoder)
            case .inAppPurchaseV2(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
