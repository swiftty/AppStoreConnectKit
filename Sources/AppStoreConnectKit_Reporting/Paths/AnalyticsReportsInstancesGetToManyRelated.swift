import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AnalyticsReportsInstancesGetToManyRelated: Endpoint {
    public typealias Response = AnalyticsReportInstancesResponse

    public var path: String {
        return "/v1/analyticsReports/\(id)/instances"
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
            URLQueryItem(name: "filter[granularity]", value: parameters.filter[.granularity]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[processingDate]", value: parameters.filter[.processingDate]?.joined(separator: ",")),
            URLQueryItem(name: "fields[analyticsReportInstances]", value: parameters.fields[.analyticsReportInstances]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit.map { String($0) }),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of AnalyticsReportInstances
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(AnalyticsReportInstancesResponse.self, from: data)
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

        public struct FilterGranularity: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var daily: Self { Self(rawValue: "DAILY") }
            public static var weekly: Self { Self(rawValue: "WEEKLY") }
            public static var monthly: Self { Self(rawValue: "MONTHLY") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAnalyticsReportInstances: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var granularity: Self { Self(rawValue: "granularity") }
            public static var processingDate: Self { Self(rawValue: "processingDate") }
            public static var segments: Self { Self(rawValue: "segments") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == AnalyticsReportsInstancesGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'granularity'
    public static var granularity: RelationKey<AnalyticsReportsInstancesGetToManyRelated.Parameters.Filter, [AnalyticsReportsInstancesGetToManyRelated.Parameters.FilterGranularity]?> {
        .init(Relation(key: "filter[granularity]"))
    }
}

extension RelationKey where Group == AnalyticsReportsInstancesGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'processingDate'
    public static var processingDate: RelationKey<AnalyticsReportsInstancesGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[processingDate]"))
    }
}

extension RelationKey where Group == AnalyticsReportsInstancesGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type analyticsReportInstances
    public static var analyticsReportInstances: RelationKey<AnalyticsReportsInstancesGetToManyRelated.Parameters.Fields, [AnalyticsReportsInstancesGetToManyRelated.Parameters.FieldsAnalyticsReportInstances]?> {
        .init(Relation(key: "fields[analyticsReportInstances]"))
    }
}
