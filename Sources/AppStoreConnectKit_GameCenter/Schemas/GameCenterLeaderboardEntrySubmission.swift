import Foundation
import AppStoreConnectKit_Core

public struct GameCenterLeaderboardEntrySubmission: Hashable, Codable, Sendable {
    public var type: `Type` = .gameCenterLeaderboardEntrySubmissions

    public var id: String

    public var attributes: Attributes?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .gameCenterLeaderboardEntrySubmissions,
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

extension GameCenterLeaderboardEntrySubmission {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardEntrySubmissions
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var bundleId: String?

        public var challengeIds: [String]?

        public var context: String?

        public var scopedPlayerId: String?

        public var score: String?

        public var submittedDate: String?

        public var vendorIdentifier: String?

        public var preReleased: Bool?

        public init(
            bundleId: String? = nil,
            challengeIds: [String]? = nil,
            context: String? = nil,
            scopedPlayerId: String? = nil,
            score: String? = nil,
            submittedDate: String? = nil,
            vendorIdentifier: String? = nil,
            preReleased: Bool? = nil
        ) {
            self.bundleId = bundleId
            self.challengeIds = challengeIds
            self.context = context
            self.scopedPlayerId = scopedPlayerId
            self.score = score
            self.submittedDate = submittedDate
            self.vendorIdentifier = vendorIdentifier
            self.preReleased = preReleased
        }

        private enum CodingKeys: String, CodingKey {
            case bundleId
            case challengeIds
            case context
            case scopedPlayerId
            case score
            case submittedDate
            case vendorIdentifier
            case preReleased
        }
    }
}
