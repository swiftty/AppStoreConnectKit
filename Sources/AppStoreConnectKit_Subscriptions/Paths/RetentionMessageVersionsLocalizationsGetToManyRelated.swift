import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct RetentionMessageVersionsLocalizationsGetToManyRelated: Endpoint {
    public typealias Response = RetentionMessageLocalizationsResponse

    public var path: String {
        return "/v1/retentionMessageVersions/\(id)/localizations"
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
            URLQueryItem(name: "fields[retentionMessageLocalizations]", value: parameters.fields[.retentionMessageLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[retentionMessageVersions]", value: parameters.fields[.retentionMessageVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit.map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of RetentionMessageLocalizations
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(RetentionMessageLocalizationsResponse.self, from: data)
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

        /// comma-separated list of relationships to include
        public var include: [Include]?

        public init(
            limit: Int? = nil,
            include: [Include]? = nil
        ) {
            self.limit = limit
            self.include = include
        }

        public struct Fields: Hashable, Sendable {
            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<Fields, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
        }

        public struct FieldsRetentionMessageLocalizations: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var locale: Self { Self(rawValue: "locale") }
            public static var header: Self { Self(rawValue: "header") }
            public static var body: Self { Self(rawValue: "body") }
            public static var retentionMessageVersion: Self { Self(rawValue: "retentionMessageVersion") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsRetentionMessageVersions: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var state: Self { Self(rawValue: "state") }
            public static var retentionMessage: Self { Self(rawValue: "retentionMessage") }
            public static var localizations: Self { Self(rawValue: "localizations") }
            public static var placement: Self { Self(rawValue: "placement") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public enum Include: String, Hashable, Codable, Sendable {
            case retentionMessageVersion
        }
    }
}

extension RelationKey where Group == RetentionMessageVersionsLocalizationsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type retentionMessageLocalizations
    public static var retentionMessageLocalizations: RelationKey<RetentionMessageVersionsLocalizationsGetToManyRelated.Parameters.Fields, [RetentionMessageVersionsLocalizationsGetToManyRelated.Parameters.FieldsRetentionMessageLocalizations]?> {
        .init(Relation(key: "fields[retentionMessageLocalizations]"))
    }
}

extension RelationKey where Group == RetentionMessageVersionsLocalizationsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type retentionMessageVersions
    public static var retentionMessageVersions: RelationKey<RetentionMessageVersionsLocalizationsGetToManyRelated.Parameters.Fields, [RetentionMessageVersionsLocalizationsGetToManyRelated.Parameters.FieldsRetentionMessageVersions]?> {
        .init(Relation(key: "fields[retentionMessageVersions]"))
    }
}
