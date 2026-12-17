import Foundation
import AppStoreConnectKit_Core

public struct BetaPublicLinkUsagesV1MetricResponse: Hashable, Codable, Sendable {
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

extension BetaPublicLinkUsagesV1MetricResponse {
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

extension BetaPublicLinkUsagesV1MetricResponse.DataValue {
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

extension BetaPublicLinkUsagesV1MetricResponse.DataValue.DataPoints {
    public struct Values: Hashable, Codable, Sendable {
        public var viewCount: Int?

        public var acceptedCount: Int?

        public var didNotAcceptCount: Int?

        public var didNotMeetCriteriaCount: Int?

        public var notRelevantRatio: Double?

        public var notClearRatio: Double?

        public var notInterestingRatio: Double?

        public init(
            viewCount: Int? = nil,
            acceptedCount: Int? = nil,
            didNotAcceptCount: Int? = nil,
            didNotMeetCriteriaCount: Int? = nil,
            notRelevantRatio: Double? = nil,
            notClearRatio: Double? = nil,
            notInterestingRatio: Double? = nil
        ) {
            self.viewCount = viewCount
            self.acceptedCount = acceptedCount
            self.didNotAcceptCount = didNotAcceptCount
            self.didNotMeetCriteriaCount = didNotMeetCriteriaCount
            self.notRelevantRatio = notRelevantRatio
            self.notClearRatio = notClearRatio
            self.notInterestingRatio = notInterestingRatio
        }

        private enum CodingKeys: String, CodingKey {
            case viewCount
            case acceptedCount
            case didNotAcceptCount
            case didNotMeetCriteriaCount
            case notRelevantRatio
            case notClearRatio
            case notInterestingRatio
        }
    }
}
