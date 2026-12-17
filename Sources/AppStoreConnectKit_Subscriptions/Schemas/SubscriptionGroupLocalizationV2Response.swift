import Foundation
import AppStoreConnectKit_Core

public struct SubscriptionGroupLocalizationV2Response: Hashable, Codable, Sendable {
    public var data: SubscriptionGroupLocalizationV2

    public var included: [SubscriptionGroupVersion]?

    public var links: DocumentLinks

    public init(
        data: SubscriptionGroupLocalizationV2,
        included: [SubscriptionGroupVersion]? = nil,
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
