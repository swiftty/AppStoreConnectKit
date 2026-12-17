import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct BuildsDiagnosticSignaturesGetToManyRelated: Endpoint {
    public typealias Response = DiagnosticSignaturesResponse

    public var path: String {
        return "/v1/builds/\(id)/diagnosticSignatures"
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
            URLQueryItem(name: "filter[diagnosticType]", value: parameters.filter[.diagnosticType]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[diagnosticSignatures]", value: parameters.fields[.diagnosticSignatures]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit.map { String($0) }),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of DiagnosticSignatures
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(DiagnosticSignaturesResponse.self, from: data)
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

        public struct FilterDiagnosticType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var diskWrites: Self { Self(rawValue: "DISK_WRITES") }
            public static var hangs: Self { Self(rawValue: "HANGS") }
            public static var launches: Self { Self(rawValue: "LAUNCHES") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsDiagnosticSignatures: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var diagnosticType: Self { Self(rawValue: "diagnosticType") }
            public static var signature: Self { Self(rawValue: "signature") }
            public static var weight: Self { Self(rawValue: "weight") }
            public static var insight: Self { Self(rawValue: "insight") }
            public static var logs: Self { Self(rawValue: "logs") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == BuildsDiagnosticSignaturesGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'diagnosticType'
    public static var diagnosticType: RelationKey<BuildsDiagnosticSignaturesGetToManyRelated.Parameters.Filter, [BuildsDiagnosticSignaturesGetToManyRelated.Parameters.FilterDiagnosticType]?> {
        .init(Relation(key: "filter[diagnosticType]"))
    }
}

extension RelationKey where Group == BuildsDiagnosticSignaturesGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type diagnosticSignatures
    public static var diagnosticSignatures: RelationKey<BuildsDiagnosticSignaturesGetToManyRelated.Parameters.Fields, [BuildsDiagnosticSignaturesGetToManyRelated.Parameters.FieldsDiagnosticSignatures]?> {
        .init(Relation(key: "fields[diagnosticSignatures]"))
    }
}
