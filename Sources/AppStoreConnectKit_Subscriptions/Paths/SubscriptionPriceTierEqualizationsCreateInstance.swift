import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct SubscriptionPriceTierEqualizationsCreateInstance: Endpoint {
    public typealias Response = SubscriptionPriceTierEqualizationResponse

    public var path: String {
        return "/v1/subscriptionPriceTierEqualizations"
    }

    public var parameters: Parameters

    public init(parameters: Parameters) {
        self.parameters = parameters
    }

    public func request(with baseURL: URL) throws -> URLRequest? {
        var components = URLComponents(url: baseURL, resolvingAgainstBaseURL: true)
        components?.path = path
        components?.queryItems = [
            URLQueryItem(name: "fields[subscriptionPricePoints]", value: parameters.fields[.subscriptionPricePoints]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[subscriptionPriceTierEqualizations]", value: parameters.fields[.subscriptionPriceTierEqualizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit[priceTierPricePoints]", value: parameters.limit[.priceTierPricePoints].map { String($0) }),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "POST"
        urlRequest?.httpBody = try JSONEncoder().encode(parameters.body)
        urlRequest?.setValue("application/json", forHTTPHeaderField: "Content-Type")
        return urlRequest
    }

    /// - 201: Single SubscriptionPriceTierEqualization
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 409: Request entity error(s)
    /// - 422: Unprocessable request entity error(s)
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 201:
            return try decoder.decode(SubscriptionPriceTierEqualizationResponse.self, from: data)
        case 400, 401, 403, 409, 422, 429:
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

        /// SubscriptionPriceTierEqualization representation
        public var body: SubscriptionPriceTierEqualizationCreateRequest

        public init(
            include: [Include]? = nil,
            body: SubscriptionPriceTierEqualizationCreateRequest
        ) {
            self.include = include
            self.body = body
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

        public struct FieldsSubscriptionPricePoints: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var customerPrice: Self { Self(rawValue: "customerPrice") }
            public static var proceeds: Self { Self(rawValue: "proceeds") }
            public static var proceedsYear2: Self { Self(rawValue: "proceedsYear2") }
            public static var territory: Self { Self(rawValue: "territory") }
            public static var equalizations: Self { Self(rawValue: "equalizations") }
            public static var adjustedEqualizations: Self { Self(rawValue: "adjustedEqualizations") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsSubscriptionPriceTierEqualizations: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var equalizedPrices: Self { Self(rawValue: "equalizedPrices") }
            public static var priceTierPricePoints: Self { Self(rawValue: "priceTierPricePoints") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public enum Include: String, Hashable, Codable, Sendable {
            case priceTierPricePoints
        }
    }
}

extension RelationKey where Group == SubscriptionPriceTierEqualizationsCreateInstance.Parameters.Fields {
    /// the fields to include for returned resources of type subscriptionPricePoints
    public static var subscriptionPricePoints: RelationKey<SubscriptionPriceTierEqualizationsCreateInstance.Parameters.Fields, [SubscriptionPriceTierEqualizationsCreateInstance.Parameters.FieldsSubscriptionPricePoints]?> {
        .init(Relation(key: "fields[subscriptionPricePoints]"))
    }
}

extension RelationKey where Group == SubscriptionPriceTierEqualizationsCreateInstance.Parameters.Fields {
    /// the fields to include for returned resources of type subscriptionPriceTierEqualizations
    public static var subscriptionPriceTierEqualizations: RelationKey<SubscriptionPriceTierEqualizationsCreateInstance.Parameters.Fields, [SubscriptionPriceTierEqualizationsCreateInstance.Parameters.FieldsSubscriptionPriceTierEqualizations]?> {
        .init(Relation(key: "fields[subscriptionPriceTierEqualizations]"))
    }
}

extension RelationKey where Group == SubscriptionPriceTierEqualizationsCreateInstance.Parameters.Limit {
    /// maximum number of related priceTierPricePoints returned (when they are included)
    public static var priceTierPricePoints: RelationKey<SubscriptionPriceTierEqualizationsCreateInstance.Parameters.Limit, Int?> {
        .init(Relation(key: "limit[priceTierPricePoints]"))
    }
}
