import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AppsBetaAppReviewDetailGetToOneRelated: Endpoint {
    public typealias Response = BetaAppReviewDetailWithoutIncludesResponse

    public var path: String {
        return "/v1/apps/\(id)/betaAppReviewDetail"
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
            URLQueryItem(name: "fields[betaAppReviewDetails]", value: parameters.fields[.betaAppReviewDetails]?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: Single BetaAppReviewDetail with get
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(BetaAppReviewDetailWithoutIncludesResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var fields: Fields = Fields()

        public init() {}

        public struct Fields: Hashable, Sendable {
            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<Fields, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
        }

        public struct FieldsBetaAppReviewDetails: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var contactFirstName: Self { Self(rawValue: "contactFirstName") }
            public static var contactLastName: Self { Self(rawValue: "contactLastName") }
            public static var contactPhone: Self { Self(rawValue: "contactPhone") }
            public static var contactEmail: Self { Self(rawValue: "contactEmail") }
            public static var demoAccountName: Self { Self(rawValue: "demoAccountName") }
            public static var demoAccountPassword: Self { Self(rawValue: "demoAccountPassword") }
            public static var demoAccountRequired: Self { Self(rawValue: "demoAccountRequired") }
            public static var notes: Self { Self(rawValue: "notes") }
            public static var app: Self { Self(rawValue: "app") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == AppsBetaAppReviewDetailGetToOneRelated.Parameters.Fields {
    /// the fields to include for returned resources of type betaAppReviewDetails
    public static var betaAppReviewDetails: RelationKey<AppsBetaAppReviewDetailGetToOneRelated.Parameters.Fields, [AppsBetaAppReviewDetailGetToOneRelated.Parameters.FieldsBetaAppReviewDetails]?> {
        .init(Relation(key: "fields[betaAppReviewDetails]"))
    }
}
