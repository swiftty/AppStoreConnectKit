import Foundation
import AppStoreConnectKit_Core

public struct AlternativeDistributionPackageDeltaResponse: Hashable, Codable, Sendable {
    public var data: AlternativeDistributionPackageDelta

    public var links: DocumentLinks

    public init(
        data: AlternativeDistributionPackageDelta,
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
