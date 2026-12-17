import Foundation
import AppStoreConnectKit_Core

public struct BetaTesterUsagesV1MetricResponse: Hashable, Codable, Sendable {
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

extension BetaTesterUsagesV1MetricResponse {
    public struct DataValue: Hashable, Codable, Sendable {
        public var dataPoints: [DataPoints]?

        public var dimensions: Dimensions?

        public init(
            dataPoints: [DataPoints]? = nil,
            dimensions: Dimensions? = nil
        ) {
            self.dataPoints = dataPoints
            self.dimensions = dimensions
        }

        private enum CodingKeys: String, CodingKey {
            case dataPoints
            case dimensions
        }
    }
}

extension BetaTesterUsagesV1MetricResponse.DataValue {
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
        public var apps: Apps?

        public init(apps: Apps? = nil) {
            self.apps = apps
        }

        private enum CodingKeys: String, CodingKey {
            case apps
        }
    }
}

extension BetaTesterUsagesV1MetricResponse.DataValue.DataPoints {
    public struct Values: Hashable, Codable, Sendable {
        public var crashCount: Int?

        public var sessionCount: Int?

        public var feedbackCount: Int?

        public init(
            crashCount: Int? = nil,
            sessionCount: Int? = nil,
            feedbackCount: Int? = nil
        ) {
            self.crashCount = crashCount
            self.sessionCount = sessionCount
            self.feedbackCount = feedbackCount
        }

        private enum CodingKeys: String, CodingKey {
            case crashCount
            case sessionCount
            case feedbackCount
        }
    }
}

extension BetaTesterUsagesV1MetricResponse.DataValue.Dimensions {
    public struct Apps: Hashable, Codable, Sendable {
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

extension BetaTesterUsagesV1MetricResponse.DataValue.Dimensions.Apps {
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
