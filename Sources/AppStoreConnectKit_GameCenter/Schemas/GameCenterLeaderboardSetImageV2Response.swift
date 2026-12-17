import Foundation
import AppStoreConnectKit_Core

public struct GameCenterLeaderboardSetImageV2Response: Hashable, Codable, Sendable {
    public var data: GameCenterLeaderboardSetImageV2

    public var included: [GameCenterLeaderboardSetLocalizationV2]?

    public var links: DocumentLinks

    public init(
        data: GameCenterLeaderboardSetImageV2,
        included: [GameCenterLeaderboardSetLocalizationV2]? = nil,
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
