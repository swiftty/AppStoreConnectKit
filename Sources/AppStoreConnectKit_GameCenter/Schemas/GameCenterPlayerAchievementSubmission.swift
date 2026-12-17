import Foundation
import AppStoreConnectKit_Core

public struct GameCenterPlayerAchievementSubmission: Hashable, Codable, Sendable {
    public var type: `Type` = .gameCenterPlayerAchievementSubmissions

    public var id: String

    public var attributes: Attributes?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .gameCenterPlayerAchievementSubmissions,
        id: String,
        attributes: Attributes? = nil,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.attributes = attributes
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case attributes
        case links
    }
}

extension GameCenterPlayerAchievementSubmission {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterPlayerAchievementSubmissions
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var bundleId: String?

        public var challengeIds: [String]?

        public var percentageAchieved: Int?

        public var scopedPlayerId: String?

        public var submittedDate: String?

        public var vendorIdentifier: String?

        public var preReleased: Bool?

        public init(
            bundleId: String? = nil,
            challengeIds: [String]? = nil,
            percentageAchieved: Int? = nil,
            scopedPlayerId: String? = nil,
            submittedDate: String? = nil,
            vendorIdentifier: String? = nil,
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
