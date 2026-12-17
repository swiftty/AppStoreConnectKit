import Foundation
import AppStoreConnectKit_Core

public struct GameCenterChallengeImageResponse: Hashable, Codable, Sendable {
    public var data: GameCenterChallengeImage

    public var links: DocumentLinks

    public init(
        data: GameCenterChallengeImage,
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
