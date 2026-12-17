import Foundation
import AppStoreConnectKit_Core

public struct SubscriptionPricePointResponse: Hashable, Codable, Sendable {
    public var data: SubscriptionPricePoint

    public var included: [Territory]?

    public var links: DocumentLinks

    public init(
        data: SubscriptionPricePoint,
        included: [Territory]? = nil,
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
