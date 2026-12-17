import Foundation
import AppStoreConnectKit_Core

public struct GameCenterLeaderboardV2UpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension GameCenterLeaderboardV2UpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboards

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .gameCenterLeaderboards,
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

extension GameCenterLeaderboardV2UpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboards
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var defaultFormatter: GameCenterLeaderboardFormatter?

        public var referenceName: String?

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
}

extension GameCenterLeaderboardV2UpdateRequest.DataValue.Attributes {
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
