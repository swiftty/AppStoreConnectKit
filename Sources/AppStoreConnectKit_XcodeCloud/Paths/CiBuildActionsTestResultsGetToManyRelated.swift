import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct CiBuildActionsTestResultsGetToManyRelated: Endpoint {
    public typealias Response = CiTestResultsResponse

    public var path: String {
        return "/v1/ciBuildActions/\(id)/testResults"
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
            URLQueryItem(name: "fields[ciTestResults]", value: parameters.fields[.ciTestResults]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit.map { String($0) }),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of CiTestResults
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(CiTestResultsResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var fields: Fields = Fields()

        /// maximum resources per page
        public var limit: Int?

        public init(limit: Int? = nil) {
            self.limit = limit
        }

        public struct Fields: Hashable, Sendable {
            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<Fields, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
        }

        public struct FieldsCiTestResults: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var className: Self { Self(rawValue: "className") }
            public static var name: Self { Self(rawValue: "name") }
            public static var status: Self { Self(rawValue: "status") }
            public static var fileSource: Self { Self(rawValue: "fileSource") }
            public static var message: Self { Self(rawValue: "message") }
            public static var destinationTestResults: Self { Self(rawValue: "destinationTestResults") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == CiBuildActionsTestResultsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type ciTestResults
    public static var ciTestResults: RelationKey<CiBuildActionsTestResultsGetToManyRelated.Parameters.Fields, [CiBuildActionsTestResultsGetToManyRelated.Parameters.FieldsCiTestResults]?> {
        .init(Relation(key: "fields[ciTestResults]"))
    }
}
