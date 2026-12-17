import Foundation

public struct GameCenterGroupGameCenterLeaderboardSetsV2LinkagesRequest: Hashable, Codable, Sendable {
    public var data: [DataValue]

    public init(data: [DataValue]) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterGroupGameCenterLeaderboardSetsV2LinkagesRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboardSets

        public var id: String

        public init(
            type: `Type` = .gameCenterLeaderboardSets,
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

extension GameCenterGroupGameCenterLeaderboardSetsV2LinkagesRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardSets
    }
}
