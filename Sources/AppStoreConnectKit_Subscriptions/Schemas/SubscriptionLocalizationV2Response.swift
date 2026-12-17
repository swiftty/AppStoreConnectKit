import Foundation
import AppStoreConnectKit_Core

public struct SubscriptionLocalizationV2Response: Hashable, Codable, Sendable {
    public var data: SubscriptionLocalizationV2

    public var included: [SubscriptionVersion]?

    public var links: DocumentLinks

    public init(
        data: SubscriptionLocalizationV2,
        included: [SubscriptionVersion]? = nil,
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
