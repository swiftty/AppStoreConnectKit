import Foundation
import AppStoreConnectKit_Core

public struct SubscriptionPlanAvailabilityResponse: Hashable, Codable, Sendable {
    public var data: SubscriptionPlanAvailability

    public var included: [Territory]?

    public var links: DocumentLinks

    public init(
        data: SubscriptionPlanAvailability,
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
