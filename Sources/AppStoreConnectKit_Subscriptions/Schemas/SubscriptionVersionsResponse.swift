import Foundation
import AppStoreConnectKit_Core

public struct SubscriptionVersionsResponse: Hashable, Codable, Sendable {
    public var data: [SubscriptionVersion]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [SubscriptionVersion],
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

extension SubscriptionVersionsResponse {
    public enum Included: Hashable, Codable, Sendable {
        case subscriptionImageV2(SubscriptionImageV2)

        case subscriptionLocalizationV2(SubscriptionLocalizationV2)

        case subscription(Subscription)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .subscriptionImageV2(try SubscriptionImageV2(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .subscriptionLocalizationV2(try SubscriptionLocalizationV2(from: decoder))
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
            case .subscriptionImageV2(let value):
                try value.encode(to: encoder)
            case .subscriptionLocalizationV2(let value):
                try value.encode(to: encoder)
            case .subscription(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
