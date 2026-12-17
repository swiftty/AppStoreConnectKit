import Foundation

public struct GameCenterAchievementActivityLinkageRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterAchievementActivityLinkageRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterActivities

        public var id: String

        public init(
            type: `Type` = .gameCenterActivities,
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

extension GameCenterAchievementActivityLinkageRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterActivities
    }
}
