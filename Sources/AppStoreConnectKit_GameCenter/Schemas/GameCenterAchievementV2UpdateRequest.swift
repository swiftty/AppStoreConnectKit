import Foundation
import AppStoreConnectKit_Core

public struct GameCenterAchievementV2UpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterAchievementV2UpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterAchievements

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .gameCenterAchievements,
            id: String,
            attributes: Attributes? = nil
        ) {
            self.type = type
            self.id = id
            self.attributes = attributes
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
            case attributes
        }
    }
}

extension GameCenterAchievementV2UpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterAchievements
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var referenceName: String?

        public var points: Int?

        public var showBeforeEarned: Bool?

        public var repeatable: Bool?

        public var archived: Bool?

        public var activityProperties: StringToStringMap?

        public init(
            referenceName: String? = nil,
            points: Int? = nil,
            showBeforeEarned: Bool? = nil,
            repeatable: Bool? = nil,
            archived: Bool? = nil,
            activityProperties: StringToStringMap? = nil
        ) {
            self.referenceName = referenceName
            self.points = points
            self.showBeforeEarned = showBeforeEarned
            self.repeatable = repeatable
            self.archived = archived
            self.activityProperties = activityProperties
        }

        private enum CodingKeys: String, CodingKey {
            case referenceName
            case points
            case showBeforeEarned
            case repeatable
            case archived
            case activityProperties
        }
    }
}
