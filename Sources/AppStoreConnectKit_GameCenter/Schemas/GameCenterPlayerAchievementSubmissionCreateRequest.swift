import Foundation

public struct GameCenterPlayerAchievementSubmissionCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterPlayerAchievementSubmissionCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterPlayerAchievementSubmissions

        public var attributes: Attributes

        public init(
            type: `Type` = .gameCenterPlayerAchievementSubmissions,
            attributes: Attributes
        ) {
            self.type = type
            self.attributes = attributes
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case attributes
        }
    }
}

extension GameCenterPlayerAchievementSubmissionCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterPlayerAchievementSubmissions
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var bundleId: String

        public var challengeIds: [String]?

        public var percentageAchieved: Int

        public var scopedPlayerId: String

        public var submittedDate: String?

        public var vendorIdentifier: String

        public var preReleased: Bool?

        public init(
            bundleId: String,
            challengeIds: [String]? = nil,
            percentageAchieved: Int,
            scopedPlayerId: String,
            submittedDate: String? = nil,
            vendorIdentifier: String,
            preReleased: Bool? = nil
        ) {
            self.bundleId = bundleId
            self.challengeIds = challengeIds
            self.percentageAchieved = percentageAchieved
            self.scopedPlayerId = scopedPlayerId
            self.submittedDate = submittedDate
            self.vendorIdentifier = vendorIdentifier
            self.preReleased = preReleased
        }

        private enum CodingKeys: String, CodingKey {
            case bundleId
            case challengeIds
            case percentageAchieved
            case scopedPlayerId
            case submittedDate
            case vendorIdentifier
            case preReleased
        }
    }
}
