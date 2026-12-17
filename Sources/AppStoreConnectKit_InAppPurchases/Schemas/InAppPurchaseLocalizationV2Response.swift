import Foundation
import AppStoreConnectKit_Core

public struct InAppPurchaseLocalizationV2Response: Hashable, Codable, Sendable {
    public var data: InAppPurchaseLocalizationV2

    public var included: [InAppPurchaseVersion]?

    public var links: DocumentLinks

    public init(
        data: InAppPurchaseLocalizationV2,
        included: [InAppPurchaseVersion]? = nil,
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
