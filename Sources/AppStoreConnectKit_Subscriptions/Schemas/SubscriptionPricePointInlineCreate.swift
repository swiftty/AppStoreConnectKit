import Foundation

public struct SubscriptionPricePointInlineCreate: Hashable, Codable, Sendable {
    public var type: `Type` = .subscriptionPricePoints

    public var id: String?

    public init(
        type: `Type` = .subscriptionPricePoints,
        id: String? = nil
    ) {
        self.type = type
        self.id = id
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
    }
}

extension SubscriptionPricePointInlineCreate {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionPricePoints
    }
}
