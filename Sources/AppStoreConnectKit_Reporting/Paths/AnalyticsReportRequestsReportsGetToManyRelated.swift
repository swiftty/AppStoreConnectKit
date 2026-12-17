import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AnalyticsReportRequestsReportsGetToManyRelated: Endpoint {
    public typealias Response = AnalyticsReportsResponse

    public var path: String {
        return "/v1/analyticsReportRequests/\(id)/reports"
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
            URLQueryItem(name: "filter[name]", value: parameters.filter[.name]?.joined(separator: ",")),
            URLQueryItem(name: "filter[category]", value: parameters.filter[.category]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[analyticsReports]", value: parameters.fields[.analyticsReports]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit.map { String($0) }),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of AnalyticsReports
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(AnalyticsReportsResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var filter: Filter = Filter()

        public var fields: Fields = Fields()

        /// maximum resources per page
        public var limit: Int?

        public init(limit: Int? = nil) {
            self.limit = limit
        }

        public struct Filter: Hashable, Sendable {
            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<Filter, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
        }

        public struct Fields: Hashable, Sendable {
            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<Fields, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
        }

        public struct FilterCategory: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var appUsage: Self { Self(rawValue: "APP_USAGE") }
            public static var appStoreEngagement: Self { Self(rawValue: "APP_STORE_ENGAGEMENT") }
            public static var commerce: Self { Self(rawValue: "COMMERCE") }
            public static var frameworkUsage: Self { Self(rawValue: "FRAMEWORK_USAGE") }
            public static var performance: Self { Self(rawValue: "PERFORMANCE") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAnalyticsReports: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var category: Self { Self(rawValue: "category") }
            public static var instances: Self { Self(rawValue: "instances") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == AnalyticsReportRequestsReportsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'name'
    public static var name: RelationKey<AnalyticsReportRequestsReportsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[name]"))
    }
}

extension RelationKey where Group == AnalyticsReportRequestsReportsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'category'
    public static var category: RelationKey<AnalyticsReportRequestsReportsGetToManyRelated.Parameters.Filter, [AnalyticsReportRequestsReportsGetToManyRelated.Parameters.FilterCategory]?> {
        .init(Relation(key: "filter[category]"))
    }
}

extension RelationKey where Group == AnalyticsReportRequestsReportsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type analyticsReports
    public static var analyticsReports: RelationKey<AnalyticsReportRequestsReportsGetToManyRelated.Parameters.Fields, [AnalyticsReportRequestsReportsGetToManyRelated.Parameters.FieldsAnalyticsReports]?> {
        .init(Relation(key: "fields[analyticsReports]"))
    }
}
