import Foundation
import AppStoreConnectKit_Core

public struct GameCenterChallengeVersionsResponse: Hashable, Codable, Sendable {
    public var data: [GameCenterChallengeVersion]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [GameCenterChallengeVersion],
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

extension GameCenterChallengeVersionsResponse {
    public enum Included: Hashable, Codable, Sendable {
        case gameCenterChallengeImage(GameCenterChallengeImage)

        case gameCenterChallengeLocalization(GameCenterChallengeLocalization)

        case gameCenterChallengeVersionRelease(GameCenterChallengeVersionRelease)

        case gameCenterChallenge(GameCenterChallenge)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .gameCenterChallengeImage(try GameCenterChallengeImage(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterChallengeLocalization(try GameCenterChallengeLocalization(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterChallengeVersionRelease(try GameCenterChallengeVersionRelease(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterChallenge(try GameCenterChallenge(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .gameCenterChallengeImage(let value):
                try value.encode(to: encoder)
            case .gameCenterChallengeLocalization(let value):
                try value.encode(to: encoder)
            case .gameCenterChallengeVersionRelease(let value):
                try value.encode(to: encoder)
            case .gameCenterChallenge(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
