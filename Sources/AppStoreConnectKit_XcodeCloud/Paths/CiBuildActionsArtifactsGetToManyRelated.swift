import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct CiBuildActionsArtifactsGetToManyRelated: Endpoint {
    public typealias Response = CiArtifactsResponse

    public var path: String {
        return "/v1/ciBuildActions/\(id)/artifacts"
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
            URLQueryItem(name: "fields[ciArtifacts]", value: parameters.fields[.ciArtifacts]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit.map { String($0) }),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of CiArtifacts
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(CiArtifactsResponse.self, from: data)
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

        public struct FieldsCiArtifacts: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var fileType: Self { Self(rawValue: "fileType") }
            public static var fileName: Self { Self(rawValue: "fileName") }
            public static var fileSize: Self { Self(rawValue: "fileSize") }
            public static var downloadUrl: Self { Self(rawValue: "downloadUrl") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == CiBuildActionsArtifactsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type ciArtifacts
    public static var ciArtifacts: RelationKey<CiBuildActionsArtifactsGetToManyRelated.Parameters.Fields, [CiBuildActionsArtifactsGetToManyRelated.Parameters.FieldsCiArtifacts]?> {
        .init(Relation(key: "fields[ciArtifacts]"))
    }
}
