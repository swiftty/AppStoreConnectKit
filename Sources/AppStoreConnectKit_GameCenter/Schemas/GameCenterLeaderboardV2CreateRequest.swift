import Foundation
import AppStoreConnectKit_Core

public struct GameCenterLeaderboardV2CreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public var included: [GameCenterLeaderboardVersionV2InlineCreate]?

    public init(
        data: DataValue,
        included: [GameCenterLeaderboardVersionV2InlineCreate]? = nil
    ) {
        self.data = data
        self.included = included
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case included
    }
}

extension GameCenterLeaderboardV2CreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .gameCenterLeaderboards

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .gameCenterLeaderboards,
            attributes: Attributes,
            relationships: Relationships
        ) {
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case attributes
            case relationships
        }
    }
}

extension GameCenterLeaderboardV2CreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboards
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var defaultFormatter: GameCenterLeaderboardFormatter

        public var referenceName: String

        public var vendorIdentifier: String

        public var submissionType: SubmissionType

        public var scoreSortType: ScoreSortType

        public var scoreRangeStart: String?

        public var scoreRangeEnd: String?

        public var recurrenceStartDate: String?

        public var recurrenceDuration: String?

        public var recurrenceRule: String?

        public var activityProperties: StringToStringMap?

        public var visibility: Visibility?

        public init(
            defaultFormatter: GameCenterLeaderboardFormatter,
            referenceName: String,
            vendorIdentifier: String,
            submissionType: SubmissionType,
            scoreSortType: ScoreSortType,
            scoreRangeStart: String? = nil,
            scoreRangeEnd: String? = nil,
            recurrenceStartDate: String? = nil,
            recurrenceDuration: String? = nil,
            recurrenceRule: String? = nil,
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
            case activityProperties
            case visibility
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var gameCenterDetail: GameCenterDetail?

        public var gameCenterGroup: GameCenterGroup?

        public var gameCenterLeaderboardSets: GameCenterLeaderboardSets?

        public var versions: Versions

        public init(
            gameCenterDetail: GameCenterDetail? = nil,
            gameCenterGroup: GameCenterGroup? = nil,
            gameCenterLeaderboardSets: GameCenterLeaderboardSets? = nil,
            versions: Versions
        ) {
            self.gameCenterDetail = gameCenterDetail
            self.gameCenterGroup = gameCenterGroup
            self.gameCenterLeaderboardSets = gameCenterLeaderboardSets
            self.versions = versions
        }

        private enum CodingKeys: String, CodingKey {
            case gameCenterDetail
            case gameCenterGroup
            case gameCenterLeaderboardSets
            case versions
        }
    }
}

extension GameCenterLeaderboardV2CreateRequest.DataValue.Attributes {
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

extension GameCenterLeaderboardV2CreateRequest.DataValue.Relationships {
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
        public var data: [DataValue]?

        public init(data: [DataValue]? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Versions: Hashable, Codable, Sendable {
        public var data: [DataValue]

        public init(data: [DataValue]) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension GameCenterLeaderboardV2CreateRequest.DataValue.Relationships.GameCenterDetail {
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

extension GameCenterLeaderboardV2CreateRequest.DataValue.Relationships.GameCenterDetail.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterDetails
    }
}

extension GameCenterLeaderboardV2CreateRequest.DataValue.Relationships.GameCenterGroup {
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

extension GameCenterLeaderboardV2CreateRequest.DataValue.Relationships.GameCenterGroup.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterGroups
    }
}

extension GameCenterLeaderboardV2CreateRequest.DataValue.Relationships.GameCenterLeaderboardSets {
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

extension GameCenterLeaderboardV2CreateRequest.DataValue.Relationships.GameCenterLeaderboardSets.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardSets
    }
}

extension GameCenterLeaderboardV2CreateRequest.DataValue.Relationships.Versions {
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

extension GameCenterLeaderboardV2CreateRequest.DataValue.Relationships.Versions.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case gameCenterLeaderboardVersions
    }
}
