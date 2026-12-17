import Foundation

public struct PromotedPurchaseResponse: Hashable, Codable, Sendable {
    public var data: PromotedPurchase

    public var included: [Included]?

    public var links: DocumentLinks

    public init(
        data: PromotedPurchase,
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

extension PromotedPurchaseResponse {
    public enum Included: Hashable, Codable, Sendable {
        case inAppPurchaseV2(InAppPurchaseV2)

        case subscription(Subscription)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .inAppPurchaseV2(try InAppPurchaseV2(from: decoder))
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
            case .inAppPurchaseV2(let value):
                try value.encode(to: encoder)
            case .subscription(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
