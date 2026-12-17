import Foundation
import AppStoreConnectKit_Core

public struct GameCenterLeaderboardSetLocalizationsV2Response: Hashable, Codable, Sendable {
    public var data: [GameCenterLeaderboardSetLocalizationV2]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [GameCenterLeaderboardSetLocalizationV2],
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

extension GameCenterLeaderboardSetLocalizationsV2Response {
    public enum Included: Hashable, Codable, Sendable {
        case gameCenterLeaderboardSetImageV2(GameCenterLeaderboardSetImageV2)

        case gameCenterLeaderboardSetVersionV2(GameCenterLeaderboardSetVersionV2)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .gameCenterLeaderboardSetImageV2(try GameCenterLeaderboardSetImageV2(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterLeaderboardSetVersionV2(try GameCenterLeaderboardSetVersionV2(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .gameCenterLeaderboardSetImageV2(let value):
                try value.encode(to: encoder)
            case .gameCenterLeaderboardSetVersionV2(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
