import Foundation

public struct GameCenterLeaderboardEntrySubmissionCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterLeaderboardEntrySubmissionCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboardEntrySubmissions

        public var attributes: Attributes

        public init(
            type: `Type` = .gameCenterLeaderboardEntrySubmissions,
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

extension GameCenterLeaderboardEntrySubmissionCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardEntrySubmissions
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var bundleId: String

        public var challengeIds: [String]?

        public var context: String?

        public var scopedPlayerId: String

        public var score: String

        public var submittedDate: String?

        public var vendorIdentifier: String

        public var preReleased: Bool?

        public init(
            bundleId: String,
            challengeIds: [String]? = nil,
            context: String? = nil,
            scopedPlayerId: String,
            score: String,
            submittedDate: String? = nil,
            vendorIdentifier: String,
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
