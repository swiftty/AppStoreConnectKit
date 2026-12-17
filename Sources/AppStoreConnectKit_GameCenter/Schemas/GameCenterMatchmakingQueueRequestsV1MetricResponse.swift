import Foundation
import AppStoreConnectKit_Core

public struct GameCenterMatchmakingQueueRequestsV1MetricResponse: Hashable, Codable, Sendable {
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

extension GameCenterMatchmakingQueueRequestsV1MetricResponse {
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

extension GameCenterMatchmakingQueueRequestsV1MetricResponse.DataValue {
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

        public var gameCenterDetail: GameCenterDetail?

        public init(
            result: ResultValue? = nil,
            gameCenterDetail: GameCenterDetail? = nil
        ) {
            self.result = result
            self.gameCenterDetail = gameCenterDetail
        }

        private enum CodingKeys: String, CodingKey {
            case result
            case gameCenterDetail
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

extension GameCenterMatchmakingQueueRequestsV1MetricResponse.DataValue.DataPoints {
    public struct Values: Hashable, Codable, Sendable {
        public var count: Int?

        public var averageSecondsInQueue: Double?

        public var p50SecondsInQueue: Double?

        public var p95SecondsInQueue: Double?

        public init(
            count: Int? = nil,
            averageSecondsInQueue: Double? = nil,
            p50SecondsInQueue: Double? = nil,
            p95SecondsInQueue: Double? = nil
        ) {
            self.count = count
            self.averageSecondsInQueue = averageSecondsInQueue
            self.p50SecondsInQueue = p50SecondsInQueue
            self.p95SecondsInQueue = p95SecondsInQueue
        }

        private enum CodingKeys: String, CodingKey {
            case count
            case averageSecondsInQueue
            case p50SecondsInQueue
            case p95SecondsInQueue
        }
    }
}

extension GameCenterMatchmakingQueueRequestsV1MetricResponse.DataValue.Dimensions {
    public struct ResultValue: Hashable, Codable, Sendable {
        public var links: Links?

        public var data: DataValue?

        public init(
            links: Links? = nil,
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

    public struct GameCenterDetail: Hashable, Codable, Sendable {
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

extension GameCenterMatchmakingQueueRequestsV1MetricResponse.DataValue.Dimensions.ResultValue {
    public struct Links: Hashable, Codable, Sendable {
        public var groupBy: Link?

        public init(groupBy: Link? = nil) {
            self.groupBy = groupBy
        }

        private enum CodingKeys: String, CodingKey {
            case groupBy
        }
    }

    public struct DataValue: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var matched: Self { Self(rawValue: "MATCHED") }
        public static var canceled: Self { Self(rawValue: "CANCELED") }
        public static var expired: Self { Self(rawValue: "EXPIRED") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension GameCenterMatchmakingQueueRequestsV1MetricResponse.DataValue.Dimensions.GameCenterDetail {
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
