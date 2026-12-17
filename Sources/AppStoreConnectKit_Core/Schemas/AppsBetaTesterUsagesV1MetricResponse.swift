import Foundation

public struct AppsBetaTesterUsagesV1MetricResponse: Hashable, Codable, Sendable {
    public var data: [DataValue]

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public var included: [BetaTester]?

    public init(
        data: [DataValue],
        links: PagedDocumentLinks,
        meta: PagingInformation? = nil,
        included: [BetaTester]? = nil
    ) {
        self.data = data
        self.links = links
        self.meta = meta
        self.included = included
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case links
        case meta
        case included
    }
}

extension AppsBetaTesterUsagesV1MetricResponse {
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

extension AppsBetaTesterUsagesV1MetricResponse.DataValue {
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
        public var betaTesters: BetaTesters?

        public init(betaTesters: BetaTesters? = nil) {
            self.betaTesters = betaTesters
        }

        private enum CodingKeys: String, CodingKey {
            case betaTesters
        }
    }
}

extension AppsBetaTesterUsagesV1MetricResponse.DataValue.DataPoints {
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

extension AppsBetaTesterUsagesV1MetricResponse.DataValue.Dimensions {
    public struct BetaTesters: Hashable, Codable, Sendable {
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

extension AppsBetaTesterUsagesV1MetricResponse.DataValue.Dimensions.BetaTesters {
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
