import Foundation
import AppStoreConnectKit_Core

public struct SubscriptionPriceTierEqualizationResponse: Hashable, Codable, Sendable {
    public var data: SubscriptionPriceTierEqualization

    public var included: [SubscriptionPricePoint]?

    public var links: DocumentLinks

    public init(
        data: SubscriptionPriceTierEqualization,
        included: [SubscriptionPricePoint]? = nil,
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
