import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct GameCenterMatchmakingQueuesExperimentMatchmakingQueueSizesGetMetrics: Endpoint {
    public typealias Response = GameCenterMatchmakingQueueSizesV1MetricResponse

    public var path: String {
        return "/v1/gameCenterMatchmakingQueues/\(id)/metrics/experimentMatchmakingQueueSizes"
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
            return try decoder.decode(GameCenterMatchmakingQueueSizesV1MetricResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        /// the granularity of the per-group dataset
        public var granularity: Granularity

        /// comma-separated list of sort expressions; metrics will be sorted as specified
        public var sort: [Sort]?

        /// maximum number of groups to return per page
        public var limit: Int?

        public init(
            granularity: Granularity,
            sort: [Sort]? = nil,
            limit: Int? = nil
        ) {
            self.granularity = granularity
            self.sort = sort
            self.limit = limit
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

        public struct Sort: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var count: Self { Self(rawValue: "count") }
            public static var countDesc: Self { Self(rawValue: "-count") }
            public static var averageNumberOfRequests: Self { Self(rawValue: "averageNumberOfRequests") }
            public static var averageNumberOfRequestsDesc: Self { Self(rawValue: "-averageNumberOfRequests") }
            public static var p50NumberOfRequests: Self { Self(rawValue: "p50NumberOfRequests") }
            public static var p50NumberOfRequestsDesc: Self { Self(rawValue: "-p50NumberOfRequests") }
            public static var p95NumberOfRequests: Self { Self(rawValue: "p95NumberOfRequests") }
            public static var p95NumberOfRequestsDesc: Self { Self(rawValue: "-p95NumberOfRequests") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}
