import Foundation

public struct ProposedSubscriptionPriceTier: Hashable, Codable, Sendable {
    public var minQuantity: Int

    public var subscriptionPricePointId: String

    public init(
        minQuantity: Int,
        subscriptionPricePointId: String
    ) {
        self.minQuantity = minQuantity
        self.subscriptionPricePointId = subscriptionPricePointId
    }

    private enum CodingKeys: String, CodingKey {
        case minQuantity
        case subscriptionPricePointId
    }
}
