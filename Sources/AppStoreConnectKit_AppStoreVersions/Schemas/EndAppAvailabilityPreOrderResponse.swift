import Foundation
import AppStoreConnectKit_Core

public struct EndAppAvailabilityPreOrderResponse: Hashable, Codable, Sendable {
    public var data: EndAppAvailabilityPreOrder

    public var links: DocumentLinks

    public init(
        data: EndAppAvailabilityPreOrder,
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
