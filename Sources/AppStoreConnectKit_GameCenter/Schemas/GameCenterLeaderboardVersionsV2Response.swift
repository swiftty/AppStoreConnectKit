import Foundation
import AppStoreConnectKit_Core

public struct GameCenterLeaderboardVersionsV2Response: Hashable, Codable, Sendable {
    public var data: [GameCenterLeaderboardVersionV2]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [GameCenterLeaderboardVersionV2],
        included: [Included]? = nil,
        links: PagedDocumentLinks,
        meta: PagingInformation? = nil
    ) {
        self.data = data
        self.included = included
        self.links = links
        self.meta = meta
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case included
        case links
        case meta
    }
}

extension GameCenterLeaderboardVersionsV2Response {
    public enum Included: Hashable, Codable, Sendable {
        case gameCenterLeaderboardLocalizationV2(GameCenterLeaderboardLocalizationV2)

        case gameCenterLeaderboardV2(GameCenterLeaderboardV2)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .gameCenterLeaderboardLocalizationV2(try GameCenterLeaderboardLocalizationV2(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterLeaderboardV2(try GameCenterLeaderboardV2(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .gameCenterLeaderboardLocalizationV2(let value):
                try value.encode(to: encoder)
            case .gameCenterLeaderboardV2(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
