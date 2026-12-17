import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct BuildsPerfPowerMetricsGetToManyRelated: Endpoint {
    public typealias Response = xcodeMetrics

    public var path: String {
        return "/v1/builds/\(id)/perfPowerMetrics"
    }

    /// the id of the requested resource
    public var id: String

    public var parameters: Parameters = Parameters()

    public init(
        id: String,
        parameters: Parameters = Parameters()
    ) {
        self.id = id
        self.parameters = parameters
    }

    public func request(with baseURL: URL) throws -> URLRequest? {
        var components = URLComponents(url: baseURL, resolvingAgainstBaseURL: true)
        components?.path = path
        components?.queryItems = [
            URLQueryItem(name: "filter[platform]", value: parameters.filter[.platform]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[metricType]", value: parameters.filter[.metricType]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[deviceType]", value: parameters.filter[.deviceType]?.joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of PerfPowerMetrics
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(xcodeMetrics.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var filter: Filter = Filter()

        public init() {}

        public struct Filter: Hashable, Sendable {
            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<Filter, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
        }

        public enum FilterPlatform: String, Hashable, Codable, Sendable {
            case iOS = "IOS"
        }

        public struct FilterMetricType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var disk: Self { Self(rawValue: "DISK") }
            public static var hang: Self { Self(rawValue: "HANG") }
            public static var battery: Self { Self(rawValue: "BATTERY") }
            public static var launch: Self { Self(rawValue: "LAUNCH") }
            public static var memory: Self { Self(rawValue: "MEMORY") }
            public static var animation: Self { Self(rawValue: "ANIMATION") }
            public static var termination: Self { Self(rawValue: "TERMINATION") }
            public static var storage: Self { Self(rawValue: "STORAGE") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == BuildsPerfPowerMetricsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'platform'
    public static var platform: RelationKey<BuildsPerfPowerMetricsGetToManyRelated.Parameters.Filter, [BuildsPerfPowerMetricsGetToManyRelated.Parameters.FilterPlatform]?> {
        .init(Relation(key: "filter[platform]"))
    }
}

extension RelationKey where Group == BuildsPerfPowerMetricsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'metricType'
    public static var metricType: RelationKey<BuildsPerfPowerMetricsGetToManyRelated.Parameters.Filter, [BuildsPerfPowerMetricsGetToManyRelated.Parameters.FilterMetricType]?> {
        .init(Relation(key: "filter[metricType]"))
    }
}

extension RelationKey where Group == BuildsPerfPowerMetricsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'deviceType'
    public static var deviceType: RelationKey<BuildsPerfPowerMetricsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[deviceType]"))
    }
}
