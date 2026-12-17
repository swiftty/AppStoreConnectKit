import Foundation
import AppStoreConnectKit_Core

public struct GameCenterMatchmakingQueueSizesV1MetricResponse: Hashable, Codable, Sendable {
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

extension GameCenterMatchmakingQueueSizesV1MetricResponse {
    public struct DataValue: Hashable, Codable, Sendable {
        public var dataPoints: [DataPoints]?

        public var granularity: Granularity?

        public init(
            dataPoints: [DataPoints]? = nil,
            granularity: Granularity? = nil
        ) {
            self.dataPoints = dataPoints
            self.granularity = granularity
        }

        private enum CodingKeys: String, CodingKey {
            case dataPoints
            case granularity
        }
    }
}

extension GameCenterMatchmakingQueueSizesV1MetricResponse.DataValue {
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

extension GameCenterMatchmakingQueueSizesV1MetricResponse.DataValue.DataPoints {
    public struct Values: Hashable, Codable, Sendable {
        public var count: Int?

        public var averageNumberOfRequests: Double?

        public var p50NumberOfRequests: Double?

        public var p95NumberOfRequests: Double?

        public init(
            count: Int? = nil,
            averageNumberOfRequests: Double? = nil,
            p50NumberOfRequests: Double? = nil,
            p95NumberOfRequests: Double? = nil
        ) {
            self.count = count
            self.averageNumberOfRequests = averageNumberOfRequests
            self.p50NumberOfRequests = p50NumberOfRequests
            self.p95NumberOfRequests = p95NumberOfRequests
        }

        private enum CodingKeys: String, CodingKey {
            case count
            case averageNumberOfRequests
            case p50NumberOfRequests
            case p95NumberOfRequests
        }
    }
}
