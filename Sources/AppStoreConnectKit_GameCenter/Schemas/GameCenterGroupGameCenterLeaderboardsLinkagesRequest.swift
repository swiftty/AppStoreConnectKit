import Foundation

public struct GameCenterGroupGameCenterLeaderboardsLinkagesRequest: Hashable, Codable, Sendable {
    public var data: [DataValue]

    public init(data: [DataValue]) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterGroupGameCenterLeaderboardsLinkagesRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboards

        public var id: String

        public init(
            type: `Type` = .gameCenterLeaderboards,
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

extension GameCenterGroupGameCenterLeaderboardsLinkagesRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboards
    }
}
