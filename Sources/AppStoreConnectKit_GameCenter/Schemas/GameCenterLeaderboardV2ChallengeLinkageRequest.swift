import Foundation

public struct GameCenterLeaderboardV2ChallengeLinkageRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterLeaderboardV2ChallengeLinkageRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterChallenges

        public var id: String

        public init(
            type: `Type` = .gameCenterChallenges,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension GameCenterLeaderboardV2ChallengeLinkageRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterChallenges
    }
}
