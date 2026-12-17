import Foundation
import AppStoreConnectKit_Core

public struct GameCenterChallengeVersionReleaseResponse: Hashable, Codable, Sendable {
    public var data: GameCenterChallengeVersionRelease

    public var included: [GameCenterChallengeVersion]?

    public var links: DocumentLinks

    public init(
        data: GameCenterChallengeVersionRelease,
        included: [GameCenterChallengeVersion]? = nil,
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
