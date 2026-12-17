import Foundation
import AppStoreConnectKit_Core

public struct InAppPurchaseImageV2Response: Hashable, Codable, Sendable {
    public var data: InAppPurchaseImageV2

    public var links: DocumentLinks

    public init(
        data: InAppPurchaseImageV2,
        links: DocumentLinks
    ) {
        self.data = data
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case links
    }
}
