import Foundation
import AppStoreConnectKit_Core

public struct GameCenterAchievementImageResponse: Hashable, Codable, Sendable {
    public var data: GameCenterAchievementImage

    public var included: [GameCenterAchievementLocalization]?

    public var links: DocumentLinks

    public init(
        data: GameCenterAchievementImage,
        included: [GameCenterAchievementLocalization]? = nil,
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
