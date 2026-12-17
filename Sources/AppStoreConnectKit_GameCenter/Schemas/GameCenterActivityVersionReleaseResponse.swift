import Foundation
import AppStoreConnectKit_Core

public struct GameCenterActivityVersionReleaseResponse: Hashable, Codable, Sendable {
    public var data: GameCenterActivityVersionRelease

    public var included: [GameCenterActivityVersion]?

    public var links: DocumentLinks

    public init(
        data: GameCenterActivityVersionRelease,
        included: [GameCenterActivityVersion]? = nil,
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
