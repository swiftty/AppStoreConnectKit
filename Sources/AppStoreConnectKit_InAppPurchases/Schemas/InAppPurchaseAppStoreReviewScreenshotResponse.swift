import Foundation
import AppStoreConnectKit_Core

public struct InAppPurchaseAppStoreReviewScreenshotResponse: Hashable, Codable, Sendable {
    public var data: InAppPurchaseAppStoreReviewScreenshot

    public var included: [InAppPurchaseV2]?

    public var links: DocumentLinks

    public init(
        data: InAppPurchaseAppStoreReviewScreenshot,
        included: [InAppPurchaseV2]? = nil,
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
