import Foundation
import AppStoreConnectKit_Core

public struct SubscriptionAvailabilityResponse: Hashable, Codable, Sendable {
    public var data: SubscriptionAvailability

    public var included: [Territory]?

    public var links: DocumentLinks

    public init(
        data: SubscriptionAvailability,
        included: [Territory]? = nil,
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
