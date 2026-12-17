import Foundation
import AppStoreConnectKit_Core

public struct BetaBuildUsagesV1MetricResponse: Hashable, Codable, Sendable {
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

extension BetaBuildUsagesV1MetricResponse {
    public struct DataValue: Hashable, Codable, Sendable {
        public var dataPoints: [DataPoints]?

        public init(dataPoints: [DataPoints]? = nil) {
            self.dataPoints = dataPoints
        }

        private enum CodingKeys: String, CodingKey {
            case dataPoints
        }
    }
}

extension BetaBuildUsagesV1MetricResponse.DataValue {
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
}

extension BetaBuildUsagesV1MetricResponse.DataValue.DataPoints {
    public struct Values: Hashable, Codable, Sendable {
        public var crashCount: Int?

        public var installCount: Int?

        public var sessionCount: Int?

        public var feedbackCount: Int?

        public var inviteCount: Int?

        public init(
            crashCount: Int? = nil,
            installCount: Int? = nil,
            sessionCount: Int? = nil,
            feedbackCount: Int? = nil,
            inviteCount: Int? = nil
        ) {
            self.crashCount = crashCount
            self.installCount = installCount
            self.sessionCount = sessionCount
            self.feedbackCount = feedbackCount
            self.inviteCount = inviteCount
        }

        private enum CodingKeys: String, CodingKey {
            case crashCount
            case installCount
            case sessionCount
            case feedbackCount
            case inviteCount
        }
    }
}
