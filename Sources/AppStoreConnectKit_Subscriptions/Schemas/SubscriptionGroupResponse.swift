import Foundation
import AppStoreConnectKit_Core

public struct SubscriptionGroupResponse: Hashable, Codable, Sendable {
    public var data: SubscriptionGroup

    public var included: [Included]?

    public var links: DocumentLinks

    public init(
        data: SubscriptionGroup,
        included: [Included]? = nil,
        links: DocumentLinks
    ) {
        self.data = data
        self.included = included
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case included
        case links
    }
}

extension SubscriptionGroupResponse {
    public enum Included: Hashable, Codable, Sendable {
        case subscriptionGroupLocalization(SubscriptionGroupLocalization)

        case subscriptionGroupVersion(SubscriptionGroupVersion)

        case subscription(Subscription)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .subscriptionGroupLocalization(try SubscriptionGroupLocalization(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .subscriptionGroupVersion(try SubscriptionGroupVersion(from: decoder))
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
            case .subscriptionGroupLocalization(let value):
                try value.encode(to: encoder)
            case .subscriptionGroupVersion(let value):
                try value.encode(to: encoder)
            case .subscription(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
