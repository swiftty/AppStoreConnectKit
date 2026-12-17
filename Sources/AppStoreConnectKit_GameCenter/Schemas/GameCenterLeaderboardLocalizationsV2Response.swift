import Foundation
import AppStoreConnectKit_Core

public struct GameCenterLeaderboardLocalizationsV2Response: Hashable, Codable, Sendable {
    public var data: [GameCenterLeaderboardLocalizationV2]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [GameCenterLeaderboardLocalizationV2],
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

extension GameCenterLeaderboardLocalizationsV2Response {
    public enum Included: Hashable, Codable, Sendable {
        case gameCenterLeaderboardImageV2(GameCenterLeaderboardImageV2)

        case gameCenterLeaderboardVersionV2(GameCenterLeaderboardVersionV2)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .gameCenterLeaderboardImageV2(try GameCenterLeaderboardImageV2(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterLeaderboardVersionV2(try GameCenterLeaderboardVersionV2(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .gameCenterLeaderboardImageV2(let value):
                try value.encode(to: encoder)
            case .gameCenterLeaderboardVersionV2(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
