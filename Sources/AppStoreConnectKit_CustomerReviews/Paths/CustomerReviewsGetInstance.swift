import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct CustomerReviewsGetInstance: Endpoint {
    public typealias Response = CustomerReviewResponse

    public var path: String {
        return "/v1/customerReviews/\(id)"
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
            URLQueryItem(name: "fields[customerReviews]", value: parameters.fields[.customerReviews]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[customerReviewResponses]", value: parameters.fields[.customerReviewResponses]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[territories]", value: parameters.fields[.territories]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: Single CustomerReview
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(CustomerReviewResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var fields: Fields = Fields()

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

        public struct FieldsCustomerReviews: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var rating: Self { Self(rawValue: "rating") }
            public static var title: Self { Self(rawValue: "title") }
            public static var body: Self { Self(rawValue: "body") }
            public static var reviewerNickname: Self { Self(rawValue: "reviewerNickname") }
            public static var createdDate: Self { Self(rawValue: "createdDate") }
            public static var territory: Self { Self(rawValue: "territory") }
            public static var response: Self { Self(rawValue: "response") }
            public static var reviewTerritory: Self { Self(rawValue: "reviewTerritory") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsCustomerReviewResponses: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var responseBody: Self { Self(rawValue: "responseBody") }
            public static var lastModifiedDate: Self { Self(rawValue: "lastModifiedDate") }
            public static var state: Self { Self(rawValue: "state") }
            public static var review: Self { Self(rawValue: "review") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public enum FieldsTerritories: String, Hashable, Codable, Sendable {
            case currency
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var response: Self { Self(rawValue: "response") }
            public static var reviewTerritory: Self { Self(rawValue: "reviewTerritory") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == CustomerReviewsGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type customerReviews
    public static var customerReviews: RelationKey<CustomerReviewsGetInstance.Parameters.Fields, [CustomerReviewsGetInstance.Parameters.FieldsCustomerReviews]?> {
        .init(Relation(key: "fields[customerReviews]"))
    }
}

extension RelationKey where Group == CustomerReviewsGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type customerReviewResponses
    public static var customerReviewResponses: RelationKey<CustomerReviewsGetInstance.Parameters.Fields, [CustomerReviewsGetInstance.Parameters.FieldsCustomerReviewResponses]?> {
        .init(Relation(key: "fields[customerReviewResponses]"))
    }
}

extension RelationKey where Group == CustomerReviewsGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type territories
    public static var territories: RelationKey<CustomerReviewsGetInstance.Parameters.Fields, [CustomerReviewsGetInstance.Parameters.FieldsTerritories]?> {
        .init(Relation(key: "fields[territories]"))
    }
}
