import Foundation
import AppStoreConnectKit_Core

public struct GameCenterLeaderboardImageResponse: Hashable, Codable, Sendable {
    public var data: GameCenterLeaderboardImage

    public var included: [GameCenterLeaderboardLocalization]?

    public var links: DocumentLinks

    public init(
        data: GameCenterLeaderboardImage,
        included: [GameCenterLeaderboardLocalization]? = nil,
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
