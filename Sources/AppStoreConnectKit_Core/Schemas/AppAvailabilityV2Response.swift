import Foundation

public struct AppAvailabilityV2Response: Hashable, Codable, Sendable {
    public var data: AppAvailabilityV2

    public var included: [TerritoryAvailability]?

    public var links: DocumentLinks

    public init(
        data: AppAvailabilityV2,
        included: [TerritoryAvailability]? = nil,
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
