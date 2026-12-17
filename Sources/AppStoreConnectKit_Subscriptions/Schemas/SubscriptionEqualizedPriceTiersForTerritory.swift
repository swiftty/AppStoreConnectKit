import Foundation

public struct SubscriptionEqualizedPriceTiersForTerritory: Hashable, Codable, Sendable {
    public var territoryId: String?

    public var basePricePointId: String?

    public var additionalPriceTiers: [ProposedSubscriptionPriceTier]?

    public init(
        territoryId: String? = nil,
        basePricePointId: String? = nil,
        additionalPriceTiers: [ProposedSubscriptionPriceTier]? = nil
    ) {
        self.territoryId = territoryId
        self.basePricePointId = basePricePointId
        self.additionalPriceTiers = additionalPriceTiers
    }

    private enum CodingKeys: String, CodingKey {
        case territoryId
        case basePricePointId
        case additionalPriceTiers
    }
}
