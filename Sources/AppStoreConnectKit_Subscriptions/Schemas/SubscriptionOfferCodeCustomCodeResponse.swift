import Foundation
import AppStoreConnectKit_Core

public struct SubscriptionOfferCodeCustomCodeResponse: Hashable, Codable, Sendable {
    public var data: SubscriptionOfferCodeCustomCode

    public var included: [SubscriptionOfferCode]?

    public var links: DocumentLinks

    public init(
        data: SubscriptionOfferCodeCustomCode,
        included: [SubscriptionOfferCode]? = nil,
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
