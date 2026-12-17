import Foundation
import AppStoreConnectKit_Core

public struct SubscriptionImageResponse: Hashable, Codable, Sendable {
    public var data: SubscriptionImage

    public var included: [Subscription]?

    public var links: DocumentLinks

    public init(
        data: SubscriptionImage,
        included: [Subscription]? = nil,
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
