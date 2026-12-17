import Foundation
import AppStoreConnectKit_Core

public struct InAppPurchaseOfferCodeOneTimeUseCodeResponse: Hashable, Codable, Sendable {
    public var data: InAppPurchaseOfferCodeOneTimeUseCode

    public var included: [Actor]?

    public var links: DocumentLinks

    public init(
        data: InAppPurchaseOfferCodeOneTimeUseCode,
        included: [Actor]? = nil,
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
