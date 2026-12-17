import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AppsAnalyticsReportRequestsGetToManyRelated: Endpoint {
    public typealias Response = AnalyticsReportRequestsResponse

    public var path: String {
        return "/v1/apps/\(id)/analyticsReportRequests"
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
            URLQueryItem(name: "filter[accessType]", value: parameters.filter[.accessType]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[analyticsReportRequests]", value: parameters.fields[.analyticsReportRequests]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[analyticsReports]", value: parameters.fields[.analyticsReports]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit[].map { String($0) }),
            URLQueryItem(name: "limit[reports]", value: parameters.limit[.reports].map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of AnalyticsReportRequests
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(AnalyticsReportRequestsResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var filter: Filter = Filter()

        public var fields: Fields = Fields()

        public var limit: LimitValue = LimitValue()

        /// comma-separated list of relationships to include
        public var include: [Include]?

        public init(include: [Include]? = nil) {
            self.include = include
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

        public struct LimitValue: Hashable, Sendable {
            /// maximum resources per page
            public subscript() -> Int? {
                get { self[RelationKey<LimitValue, Int?>(Relation(key: "limit"))] }
                set { self[RelationKey<LimitValue, Int?>(Relation(key: "limit"))] = newValue }
            }

            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<LimitValue, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
        }

        public struct FilterAccessType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var oneTimeSnapshot: Self { Self(rawValue: "ONE_TIME_SNAPSHOT") }
            public static var ongoing: Self { Self(rawValue: "ONGOING") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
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

extension RelationKey where Group == AppsAnalyticsReportRequestsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'accessType'
    public static var accessType: RelationKey<AppsAnalyticsReportRequestsGetToManyRelated.Parameters.Filter, [AppsAnalyticsReportRequestsGetToManyRelated.Parameters.FilterAccessType]?> {
        .init(Relation(key: "filter[accessType]"))
    }
}

extension RelationKey where Group == AppsAnalyticsReportRequestsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type analyticsReportRequests
    public static var analyticsReportRequests: RelationKey<AppsAnalyticsReportRequestsGetToManyRelated.Parameters.Fields, [AppsAnalyticsReportRequestsGetToManyRelated.Parameters.FieldsAnalyticsReportRequests]?> {
        .init(Relation(key: "fields[analyticsReportRequests]"))
    }
}

extension RelationKey where Group == AppsAnalyticsReportRequestsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type analyticsReports
    public static var analyticsReports: RelationKey<AppsAnalyticsReportRequestsGetToManyRelated.Parameters.Fields, [AppsAnalyticsReportRequestsGetToManyRelated.Parameters.FieldsAnalyticsReports]?> {
        .init(Relation(key: "fields[analyticsReports]"))
    }
}

extension RelationKey where Group == AppsAnalyticsReportRequestsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related reports returned (when they are included)
    public static var reports: RelationKey<AppsAnalyticsReportRequestsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[reports]"))
    }
}
