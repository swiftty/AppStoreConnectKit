import Foundation
import AppStoreConnectKit_Core

public struct GameCenterLeaderboardSetVersionsV2Response: Hashable, Codable, Sendable {
    public var data: [GameCenterLeaderboardSetVersionV2]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [GameCenterLeaderboardSetVersionV2],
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

extension GameCenterLeaderboardSetVersionsV2Response {
    public enum Included: Hashable, Codable, Sendable {
        case gameCenterLeaderboardSetLocalizationV2(GameCenterLeaderboardSetLocalizationV2)

        case gameCenterLeaderboardSetV2(GameCenterLeaderboardSetV2)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .gameCenterLeaderboardSetLocalizationV2(try GameCenterLeaderboardSetLocalizationV2(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterLeaderboardSetV2(try GameCenterLeaderboardSetV2(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .gameCenterLeaderboardSetLocalizationV2(let value):
                try value.encode(to: encoder)
            case .gameCenterLeaderboardSetV2(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
