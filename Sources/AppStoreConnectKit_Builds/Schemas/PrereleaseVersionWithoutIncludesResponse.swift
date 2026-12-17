import Foundation
import AppStoreConnectKit_Core

public struct PrereleaseVersionWithoutIncludesResponse: Hashable, Codable, Sendable {
    public var data: PrereleaseVersion

    public var links: DocumentLinks

    public init(
        data: PrereleaseVersion,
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
