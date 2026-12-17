import Foundation
import AppStoreConnectKit_Core

public struct GameCenterPlayerAchievementSubmissionResponse: Hashable, Codable, Sendable {
    public var data: GameCenterPlayerAchievementSubmission

    public var links: DocumentLinks

    public init(
        data: GameCenterPlayerAchievementSubmission,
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
