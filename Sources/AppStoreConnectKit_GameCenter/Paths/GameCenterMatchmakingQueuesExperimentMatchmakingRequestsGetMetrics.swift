import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct GameCenterMatchmakingQueuesExperimentMatchmakingRequestsGetMetrics: Endpoint {
    public typealias Response = GameCenterMatchmakingQueueRequestsV1MetricResponse

    public var path: String {
        return "/v1/gameCenterMatchmakingQueues/\(id)/metrics/experimentMatchmakingRequests"
    }

    /// the id of the requested resource
    public var id: String

    public var parameters: Parameters

    public init(
        id: String,
        parameters: Parameters
    ) {
        self.id = id
        self.parameters = parameters
    }

    public func request(with baseURL: URL) throws -> URLRequest? {
        var components = URLComponents(url: baseURL, resolvingAgainstBaseURL: true)
        components?.path = path
        components?.queryItems = [
            URLQueryItem(name: "granularity", value: parameters.granularity.rawValue),
            URLQueryItem(name: "groupBy", value: parameters.groupBy?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[result]", value: parameters.filter[.result]?.rawValue),
            URLQueryItem(name: "filter[gameCenterDetail]", value: parameters.filter[.gameCenterDetail]),
            URLQueryItem(name: "sort", value: parameters.sort?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit.map { String($0) }),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: Metrics data response
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(GameCenterMatchmakingQueueRequestsV1MetricResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var filter: Filter = Filter()

        /// the granularity of the per-group dataset
        public var granularity: Granularity

        /// the dimension by which to group the results
        public var groupBy: [GroupBy]?

        /// comma-separated list of sort expressions; metrics will be sorted as specified
        public var sort: [Sort]?

        /// maximum number of groups to return per page
        public var limit: Int?

        public init(
            granularity: Granularity,
            groupBy: [GroupBy]? = nil,
            sort: [Sort]? = nil,
            limit: Int? = nil
        ) {
            self.granularity = granularity
            self.groupBy = groupBy
            self.sort = sort
            self.limit = limit
        }

        public struct Filter: Hashable, Sendable {
            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<Filter, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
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

        public struct GroupBy: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var result: Self { Self(rawValue: "result") }
            public static var gameCenterDetail: Self { Self(rawValue: "gameCenterDetail") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FilterResult: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var matched: Self { Self(rawValue: "MATCHED") }
            public static var canceled: Self { Self(rawValue: "CANCELED") }
            public static var expired: Self { Self(rawValue: "EXPIRED") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Sort: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var count: Self { Self(rawValue: "count") }
            public static var countDesc: Self { Self(rawValue: "-count") }
            public static var averageSecondsInQueue: Self { Self(rawValue: "averageSecondsInQueue") }
            public static var averageSecondsInQueueDesc: Self { Self(rawValue: "-averageSecondsInQueue") }
            public static var p50SecondsInQueue: Self { Self(rawValue: "p50SecondsInQueue") }
            public static var p50SecondsInQueueDesc: Self { Self(rawValue: "-p50SecondsInQueue") }
            public static var p95SecondsInQueue: Self { Self(rawValue: "p95SecondsInQueue") }
            public static var p95SecondsInQueueDesc: Self { Self(rawValue: "-p95SecondsInQueue") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == GameCenterMatchmakingQueuesExperimentMatchmakingRequestsGetMetrics.Parameters.Filter {
    /// filter by 'result' attribute dimension
    public static var result: RelationKey<GameCenterMatchmakingQueuesExperimentMatchmakingRequestsGetMetrics.Parameters.Filter, GameCenterMatchmakingQueuesExperimentMatchmakingRequestsGetMetrics.Parameters.FilterResult?> {
        .init(Relation(key: "filter[result]"))
    }
}

extension RelationKey where Group == GameCenterMatchmakingQueuesExperimentMatchmakingRequestsGetMetrics.Parameters.Filter {
    /// filter by 'gameCenterDetail' relationship dimension
    public static var gameCenterDetail: RelationKey<GameCenterMatchmakingQueuesExperimentMatchmakingRequestsGetMetrics.Parameters.Filter, String?> {
        .init(Relation(key: "filter[gameCenterDetail]"))
    }
}
