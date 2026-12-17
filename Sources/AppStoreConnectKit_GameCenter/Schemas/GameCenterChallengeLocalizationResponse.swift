import Foundation
import AppStoreConnectKit_Core

public struct GameCenterChallengeLocalizationResponse: Hashable, Codable, Sendable {
    public var data: GameCenterChallengeLocalization

    public var included: [Included]?

    public var links: DocumentLinks

    public init(
        data: GameCenterChallengeLocalization,
        included: [Included]? = nil,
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

extension GameCenterChallengeLocalizationResponse {
    public enum Included: Hashable, Codable, Sendable {
        case gameCenterChallengeImage(GameCenterChallengeImage)

        case gameCenterChallengeVersion(GameCenterChallengeVersion)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .gameCenterChallengeImage(try GameCenterChallengeImage(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .gameCenterChallengeVersion(try GameCenterChallengeVersion(from: decoder))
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
            case .gameCenterChallengeVersion(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
