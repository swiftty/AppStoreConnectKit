import Foundation
import AppStoreConnectKit_Core

public struct BundleIdCapabilityResponse: Hashable, Codable, Sendable {
    public var data: BundleIdCapability

    public var links: DocumentLinks

    public init(
        data: BundleIdCapability,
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
