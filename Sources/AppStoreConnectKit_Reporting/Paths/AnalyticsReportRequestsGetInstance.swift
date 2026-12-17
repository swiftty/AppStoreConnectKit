import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AnalyticsReportRequestsGetInstance: Endpoint {
    public typealias Response = AnalyticsReportRequestResponse

    public var path: String {
        return "/v1/analyticsReportRequests/\(id)"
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
            URLQueryItem(name: "fields[analyticsReportRequests]", value: parameters.fields[.analyticsReportRequests]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[analyticsReports]", value: parameters.fields[.analyticsReports]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit[reports]", value: parameters.limit[.reports].map { String($0) }),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: Single AnalyticsReportRequest
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(AnalyticsReportRequestResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var fields: Fields = Fields()

        public var limit: Limit = Limit()

        /// comma-separated list of relationships to include
        public var include: [Include]?

        public init(include: [Include]? = nil) {
            self.include = include
        }

        public struct Fields: Hashable, Sendable {
            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<Fields, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
        }

        public struct Limit: Hashable, Sendable {
            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<Limit, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
        }

        public struct FieldsAnalyticsReportRequests: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var accessType: Self { Self(rawValue: "accessType") }
            public static var stoppedDueToInactivity: Self { Self(rawValue: "stoppedDueToInactivity") }
            public static var reports: Self { Self(rawValue: "reports") }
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

        public enum Include: String, Hashable, Codable, Sendable {
            case reports
        }
    }
}

extension RelationKey where Group == AnalyticsReportRequestsGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type analyticsReportRequests
    public static var analyticsReportRequests: RelationKey<AnalyticsReportRequestsGetInstance.Parameters.Fields, [AnalyticsReportRequestsGetInstance.Parameters.FieldsAnalyticsReportRequests]?> {
        .init(Relation(key: "fields[analyticsReportRequests]"))
    }
}

extension RelationKey where Group == AnalyticsReportRequestsGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type analyticsReports
    public static var analyticsReports: RelationKey<AnalyticsReportRequestsGetInstance.Parameters.Fields, [AnalyticsReportRequestsGetInstance.Parameters.FieldsAnalyticsReports]?> {
        .init(Relation(key: "fields[analyticsReports]"))
    }
}

extension RelationKey where Group == AnalyticsReportRequestsGetInstance.Parameters.Limit {
    /// maximum number of related reports returned (when they are included)
    public static var reports: RelationKey<AnalyticsReportRequestsGetInstance.Parameters.Limit, Int?> {
        .init(Relation(key: "limit[reports]"))
    }
}
