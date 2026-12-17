import Foundation
import AppStoreConnectKit_Core

public struct GameCenterLeaderboardSetsResponse: Hashable, Codable, Sendable {
    public var data: [GameCenterLeaderboardSet]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [GameCenterLeaderboardSet],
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

extension GameCenterLeaderboardSetsResponse {
    public enum Included: Hashable, Codable, Sendable {
        case gameCenterDetail(GameCenterDetail)

        case gameCenterGroup(GameCenterGroup)

        case gameCenterLeaderboardSetLocalization(GameCenterLeaderboardSetLocalization)

        case gameCenterLeaderboardSetRelease(GameCenterLeaderboardSetRelease)

        case gameCenterLeaderboardSet(GameCenterLeaderboardSet)

        case gameCenterLeaderboard(GameCenterLeaderboard)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .gameCenterDetail(try GameCenterDetail(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterGroup(try GameCenterGroup(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterLeaderboardSetLocalization(try GameCenterLeaderboardSetLocalization(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterLeaderboardSetRelease(try GameCenterLeaderboardSetRelease(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterLeaderboardSet(try GameCenterLeaderboardSet(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterLeaderboard(try GameCenterLeaderboard(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .gameCenterDetail(let value):
                try value.encode(to: encoder)
            case .gameCenterGroup(let value):
                try value.encode(to: encoder)
            case .gameCenterLeaderboardSetLocalization(let value):
                try value.encode(to: encoder)
            case .gameCenterLeaderboardSetRelease(let value):
                try value.encode(to: encoder)
            case .gameCenterLeaderboardSet(let value):
                try value.encode(to: encoder)
            case .gameCenterLeaderboard(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
