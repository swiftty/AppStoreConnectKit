import Foundation
import AppStoreConnectKit_Core

public struct SubscriptionImageV2Response: Hashable, Codable, Sendable {
    public var data: SubscriptionImageV2

    public var links: DocumentLinks

    public init(
        data: SubscriptionImageV2,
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
