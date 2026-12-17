import Foundation
import AppStoreConnectKit_Core

public struct InAppPurchaseOfferCodeCustomCodeResponse: Hashable, Codable, Sendable {
    public var data: InAppPurchaseOfferCodeCustomCode

    public var included: [Actor]?

    public var links: DocumentLinks

    public init(
        data: InAppPurchaseOfferCodeCustomCode,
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
