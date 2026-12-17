import Foundation
import AppStoreConnectKit_Core

public struct GameCenterLeaderboardSetReleasesResponse: Hashable, Codable, Sendable {
    public var data: [GameCenterLeaderboardSetRelease]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [GameCenterLeaderboardSetRelease],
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

extension GameCenterLeaderboardSetReleasesResponse {
    public enum Included: Hashable, Codable, Sendable {
        case gameCenterDetail(GameCenterDetail)

        case gameCenterLeaderboardSet(GameCenterLeaderboardSet)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .gameCenterDetail(try GameCenterDetail(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterLeaderboardSet(try GameCenterLeaderboardSet(from: decoder))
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
            case .gameCenterLeaderboardSet(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
