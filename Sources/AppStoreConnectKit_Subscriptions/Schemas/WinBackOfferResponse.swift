import Foundation
import AppStoreConnectKit_Core

public struct WinBackOfferResponse: Hashable, Codable, Sendable {
    public var data: WinBackOffer

    public var included: [WinBackOfferPrice]?

    public var links: DocumentLinks

    public init(
        data: WinBackOffer,
        included: [WinBackOfferPrice]? = nil,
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
