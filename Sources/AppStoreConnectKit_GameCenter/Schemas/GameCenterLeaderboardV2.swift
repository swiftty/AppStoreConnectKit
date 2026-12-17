import Foundation
import AppStoreConnectKit_Core

public struct GameCenterLeaderboardV2: Hashable, Codable, Sendable {
    public var type: `Type` = .gameCenterLeaderboards

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .gameCenterLeaderboards,
        id: String,
        attributes: Attributes? = nil,
        relationships: Relationships? = nil,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.attributes = attributes
        self.relationships = relationships
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case attributes
        case relationships
        case links
    }
}

extension GameCenterLeaderboardV2 {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboards
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var defaultFormatter: GameCenterLeaderboardFormatter?

        public var referenceName: String?

        public var vendorIdentifier: String?

        public var submissionType: SubmissionType?

        public var scoreSortType: ScoreSortType?

        public var scoreRangeStart: String?

        public var scoreRangeEnd: String?

        public var recurrenceStartDate: String?

        public var recurrenceDuration: String?

        public var recurrenceRule: String?

        public var archived: Bool?

        public var activityProperties: StringToStringMap?

        public var visibility: Visibility?

        public init(
            defaultFormatter: GameCenterLeaderboardFormatter? = nil,
            referenceName: String? = nil,
            vendorIdentifier: String? = nil,
            submissionType: SubmissionType? = nil,
            scoreSortType: ScoreSortType? = nil,
            scoreRangeStart: String? = nil,
            scoreRangeEnd: String? = nil,
            recurrenceStartDate: String? = nil,
            recurrenceDuration: String? = nil,
            recurrenceRule: String? = nil,
            archived: Bool? = nil,
            activityProperties: StringToStringMap? = nil,
            visibility: Visibility? = nil
        ) {
            self.defaultFormatter = defaultFormatter
            self.referenceName = referenceName
            self.vendorIdentifier = vendorIdentifier
            self.submissionType = submissionType
            self.scoreSortType = scoreSortType
            self.scoreRangeStart = scoreRangeStart
            self.scoreRangeEnd = scoreRangeEnd
            self.recurrenceStartDate = recurrenceStartDate
            self.recurrenceDuration = recurrenceDuration
            self.recurrenceRule = recurrenceRule
            self.archived = archived
            self.activityProperties = activityProperties
            self.visibility = visibility
        }

        private enum CodingKeys: String, CodingKey {
            case defaultFormatter
            case referenceName
            case vendorIdentifier
            case submissionType
            case scoreSortType
            case scoreRangeStart
            case scoreRangeEnd
            case recurrenceStartDate
            case recurrenceDuration
            case recurrenceRule
            case archived
            case activityProperties
            case visibility
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var gameCenterDetail: GameCenterDetail?

        public var gameCenterGroup: GameCenterGroup?

        public var gameCenterLeaderboardSets: GameCenterLeaderboardSets?

        public var gameCenterScoreModerations: GameCenterScoreModerations?

        public var activity: Activity?

        public var challenge: Challenge?

        public var versions: Versions?

        public init(
            gameCenterDetail: GameCenterDetail? = nil,
            gameCenterGroup: GameCenterGroup? = nil,
            gameCenterLeaderboardSets: GameCenterLeaderboardSets? = nil,
            gameCenterScoreModerations: GameCenterScoreModerations? = nil,
            activity: Activity? = nil,
            challenge: Challenge? = nil,
            versions: Versions? = nil
        ) {
            self.gameCenterDetail = gameCenterDetail
            self.gameCenterGroup = gameCenterGroup
            self.gameCenterLeaderboardSets = gameCenterLeaderboardSets
            self.gameCenterScoreModerations = gameCenterScoreModerations
            self.activity = activity
            self.challenge = challenge
            self.versions = versions
        }

        private enum CodingKeys: String, CodingKey {
            case gameCenterDetail
            case gameCenterGroup
            case gameCenterLeaderboardSets
            case gameCenterScoreModerations
            case activity
            case challenge
            case versions
        }
    }
}

extension GameCenterLeaderboardV2.Attributes {
    public struct SubmissionType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var bestScore: Self { Self(rawValue: "BEST_SCORE") }
        public static var mostRecentScore: Self { Self(rawValue: "MOST_RECENT_SCORE") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }

    public struct ScoreSortType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var asc: Self { Self(rawValue: "ASC") }
        public static var desc: Self { Self(rawValue: "DESC") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }

    public struct Visibility: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var showForAll: Self { Self(rawValue: "SHOW_FOR_ALL") }
        public static var hideForAll: Self { Self(rawValue: "HIDE_FOR_ALL") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension GameCenterLeaderboardV2.Relationships {
    public struct GameCenterDetail: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct GameCenterGroup: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct GameCenterLeaderboardSets: Hashable, Codable, Sendable {
        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case meta
            case data
        }
    }

    public struct GameCenterScoreModerations: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }

    public struct Activity: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var data: DataValue?

        public init(
            links: RelationshipLinks? = nil,
            data: DataValue? = nil
        ) {
            self.links = links
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case data
        }
    }

    public struct Challenge: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var data: DataValue?

        public init(
            links: RelationshipLinks? = nil,
            data: DataValue? = nil
        ) {
            self.links = links
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case data
        }
    }

    public struct Versions: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }
}

extension GameCenterLeaderboardV2.Relationships.GameCenterDetail {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterDetails

        public var id: String

        public init(
            type: `Type` = .gameCenterDetails,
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

extension GameCenterLeaderboardV2.Relationships.GameCenterDetail.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterDetails
    }
}

extension GameCenterLeaderboardV2.Relationships.GameCenterGroup {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterGroups

        public var id: String

        public init(
            type: `Type` = .gameCenterGroups,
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

extension GameCenterLeaderboardV2.Relationships.GameCenterGroup.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterGroups
    }
}

extension GameCenterLeaderboardV2.Relationships.GameCenterLeaderboardSets {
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

extension GameCenterLeaderboardV2.Relationships.GameCenterLeaderboardSets.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardSets
    }
}

extension GameCenterLeaderboardV2.Relationships.Activity {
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

extension GameCenterLeaderboardV2.Relationships.Activity.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterActivities
    }
}

extension GameCenterLeaderboardV2.Relationships.Challenge {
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

extension GameCenterLeaderboardV2.Relationships.Challenge.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterChallenges
    }
}

extension GameCenterLeaderboardV2.Relationships.Versions {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboardVersions

        public var id: String

        public init(
            type: `Type` = .gameCenterLeaderboardVersions,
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

extension GameCenterLeaderboardV2.Relationships.Versions.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardVersions
    }
}
