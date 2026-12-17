import Foundation
import AppStoreConnectKit_Core

public struct GameCenterLeaderboardSetImageResponse: Hashable, Codable, Sendable {
    public var data: GameCenterLeaderboardSetImage

    public var included: [GameCenterLeaderboardSetLocalization]?

    public var links: DocumentLinks

    public init(
        data: GameCenterLeaderboardSetImage,
        included: [GameCenterLeaderboardSetLocalization]? = nil,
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
