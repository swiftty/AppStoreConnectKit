import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct BetaTestersBetaTesterUsagesGetMetrics: Endpoint {
    public typealias Response = BetaTesterUsagesV1MetricResponse

    public var path: String {
        return "/v1/betaTesters/\(id)/metrics/betaTesterUsages"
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
            URLQueryItem(name: "period", value: parameters.period?.rawValue),
            URLQueryItem(name: "filter[apps]", value: parameters.filter[.apps]),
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
            return try decoder.decode(BetaTesterUsagesV1MetricResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var filter: Filter = Filter()

        /// the duration of the reporting period
        public var period: Period?

        /// maximum number of groups to return per page
        public var limit: Int?

        public init(
            period: Period? = nil,
            limit: Int? = nil
        ) {
            self.period = period
            self.limit = limit
        }

        public struct Filter: Hashable, Sendable {
            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<Filter, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
        }

        public struct Period: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var p7d: Self { Self(rawValue: "P7D") }
            public static var p30d: Self { Self(rawValue: "P30D") }
            public static var p90d: Self { Self(rawValue: "P90D") }
            public static var p365d: Self { Self(rawValue: "P365D") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == BetaTestersBetaTesterUsagesGetMetrics.Parameters.Filter {
    /// filter by 'apps' relationship dimension
    public static var apps: RelationKey<BetaTestersBetaTesterUsagesGetMetrics.Parameters.Filter, String> {
        .init(Relation(key: "filter[apps]"))
    }
}
