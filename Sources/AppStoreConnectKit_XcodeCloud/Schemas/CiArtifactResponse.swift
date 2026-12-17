import Foundation
import AppStoreConnectKit_Core

public struct CiArtifactResponse: Hashable, Codable, Sendable {
    public var data: CiArtifact

    public var links: DocumentLinks

    public init(
        data: CiArtifact,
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
