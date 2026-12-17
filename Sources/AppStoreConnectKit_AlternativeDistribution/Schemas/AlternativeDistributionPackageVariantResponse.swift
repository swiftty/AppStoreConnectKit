import Foundation
import AppStoreConnectKit_Core

public struct AlternativeDistributionPackageVariantResponse: Hashable, Codable, Sendable {
    public var data: AlternativeDistributionPackageVariant

    public var links: DocumentLinks

    public init(
        data: AlternativeDistributionPackageVariant,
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
