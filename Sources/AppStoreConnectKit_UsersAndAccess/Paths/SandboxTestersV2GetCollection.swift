import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct SandboxTestersV2GetCollection: Endpoint {
    public typealias Response = SandboxTestersV2Response

    public var path: String {
        return "/v2/sandboxTesters"
    }

    public var parameters: Parameters = Parameters()

    public init(parameters: Parameters = Parameters()) {
        self.parameters = parameters
    }

    public func request(with baseURL: URL) throws -> URLRequest? {
        var components = URLComponents(url: baseURL, resolvingAgainstBaseURL: true)
        components?.path = path
        components?.queryItems = [
            URLQueryItem(name: "fields[sandboxTesters]", value: parameters.fields[.sandboxTesters]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit.map { String($0) }),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of SandboxTesters
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(SandboxTestersV2Response.self, from: data)
        case 400, 401, 403, 429:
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

        public struct FieldsSandboxTesters: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var firstName: Self { Self(rawValue: "firstName") }
            public static var lastName: Self { Self(rawValue: "lastName") }
            public static var acAccountName: Self { Self(rawValue: "acAccountName") }
            public static var territory: Self { Self(rawValue: "territory") }
            public static var applePayCompatible: Self { Self(rawValue: "applePayCompatible") }
            public static var interruptPurchases: Self { Self(rawValue: "interruptPurchases") }
            public static var subscriptionRenewalRate: Self { Self(rawValue: "subscriptionRenewalRate") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == SandboxTestersV2GetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type sandboxTesters
    public static var sandboxTesters: RelationKey<SandboxTestersV2GetCollection.Parameters.Fields, [SandboxTestersV2GetCollection.Parameters.FieldsSandboxTesters]?> {
        .init(Relation(key: "fields[sandboxTesters]"))
    }
}
