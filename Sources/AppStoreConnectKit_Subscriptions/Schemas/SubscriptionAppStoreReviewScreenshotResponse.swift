import Foundation
import AppStoreConnectKit_Core

public struct SubscriptionAppStoreReviewScreenshotResponse: Hashable, Codable, Sendable {
    public var data: SubscriptionAppStoreReviewScreenshot

    public var included: [Subscription]?

    public var links: DocumentLinks

    public init(
        data: SubscriptionAppStoreReviewScreenshot,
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
