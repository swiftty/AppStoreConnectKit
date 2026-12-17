import Foundation
import AppStoreConnectKit_Core

public struct SubscriptionGroupVersionsResponse: Hashable, Codable, Sendable {
    public var data: [SubscriptionGroupVersion]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [SubscriptionGroupVersion],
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

extension SubscriptionGroupVersionsResponse {
    public enum Included: Hashable, Codable, Sendable {
        case subscriptionGroupLocalizationV2(SubscriptionGroupLocalizationV2)

        case subscriptionGroup(SubscriptionGroup)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .subscriptionGroupLocalizationV2(try SubscriptionGroupLocalizationV2(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .subscriptionGroup(try SubscriptionGroup(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .subscriptionGroupLocalizationV2(let value):
                try value.encode(to: encoder)
            case .subscriptionGroup(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
