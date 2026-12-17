import Foundation
import AppStoreConnectKit_Core

public struct GameCenterMatchmakingBooleanRuleResultsV1MetricResponse: Hashable, Codable, Sendable {
    public var data: [DataValue]

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [DataValue],
        links: PagedDocumentLinks,
        meta: PagingInformation? = nil
    ) {
        self.data = data
        self.links = links
        self.meta = meta
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case links
        case meta
    }
}

extension GameCenterMatchmakingBooleanRuleResultsV1MetricResponse {
    public struct DataValue: Hashable, Codable, Sendable {
        public var dataPoints: [DataPoints]?

        public var dimensions: Dimensions?

        public var granularity: Granularity?

        public init(
            dataPoints: [DataPoints]? = nil,
            dimensions: Dimensions? = nil,
            granularity: Granularity? = nil
        ) {
            self.dataPoints = dataPoints
            self.dimensions = dimensions
            self.granularity = granularity
        }

        private enum CodingKeys: String, CodingKey {
            case dataPoints
            case dimensions
            case granularity
        }
    }
}

extension GameCenterMatchmakingBooleanRuleResultsV1MetricResponse.DataValue {
    public struct DataPoints: Hashable, Codable, Sendable {
        public var start: String?

        public var end: String?

        public var values: Values?

        public init(
            start: String? = nil,
            end: String? = nil,
            values: Values? = nil
        ) {
            self.start = start
            self.end = end
            self.values = values
        }

        private enum CodingKeys: String, CodingKey {
            case start
            case end
            case values
        }
    }

    public struct Dimensions: Hashable, Codable, Sendable {
        public var result: ResultValue?

        public var gameCenterMatchmakingQueue: GameCenterMatchmakingQueue?

        public init(
            result: ResultValue? = nil,
            gameCenterMatchmakingQueue: GameCenterMatchmakingQueue? = nil
        ) {
            self.result = result
            self.gameCenterMatchmakingQueue = gameCenterMatchmakingQueue
        }

        private enum CodingKeys: String, CodingKey {
            case result
            case gameCenterMatchmakingQueue
        }
    }

    public struct Granularity: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var p1d: Self { Self(rawValue: "P1D") }
        public static var pt1h: Self { Self(rawValue: "PT1H") }
        public static var pt15m: Self { Self(rawValue: "PT15M") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension GameCenterMatchmakingBooleanRuleResultsV1MetricResponse.DataValue.DataPoints {
    public struct Values: Hashable, Codable, Sendable {
        public var count: Int?

        public init(count: Int? = nil) {
            self.count = count
        }

        private enum CodingKeys: String, CodingKey {
            case count
        }
    }
}

extension GameCenterMatchmakingBooleanRuleResultsV1MetricResponse.DataValue.Dimensions {
    public struct ResultValue: Hashable, Codable, Sendable {
        public var links: Links?

        public var data: String?

        public init(
            links: Links? = nil,
            data: String? = nil
        ) {
            self.links = links
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case data
        }
    }

    public struct GameCenterMatchmakingQueue: Hashable, Codable, Sendable {
        public var links: Links?

        public var data: String?

        public init(
            links: Links? = nil,
            data: String? = nil
        ) {
            self.links = links
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case data
        }
    }
}

extension GameCenterMatchmakingBooleanRuleResultsV1MetricResponse.DataValue.Dimensions.ResultValue {
    public struct Links: Hashable, Codable, Sendable {
        public var groupBy: Link?

        public init(groupBy: Link? = nil) {
            self.groupBy = groupBy
        }

        private enum CodingKeys: String, CodingKey {
            case groupBy
        }
    }
}

extension GameCenterMatchmakingBooleanRuleResultsV1MetricResponse.DataValue.Dimensions.GameCenterMatchmakingQueue {
    public struct Links: Hashable, Codable, Sendable {
        public var groupBy: Link?

        public var related: Link?

        public init(
            groupBy: Link? = nil,
            related: Link? = nil
        ) {
            self.groupBy = groupBy
            self.related = related
        }

        private enum CodingKeys: String, CodingKey {
            case groupBy
            case related
        }
    }
}
