import Foundation
import AppStoreConnectKit_Core

public struct BackgroundAssetVersionInternalBetaReleaseResponse: Hashable, Codable, Sendable {
    public var data: BackgroundAssetVersionInternalBetaRelease

    public var included: [BackgroundAssetVersion]?

    public var links: DocumentLinks

    public init(
        data: BackgroundAssetVersionInternalBetaRelease,
        included: [BackgroundAssetVersion]? = nil,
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
