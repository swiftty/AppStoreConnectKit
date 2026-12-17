import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct SubscriptionPromotionalOffersPricesGetToManyRelated: Endpoint {
    public typealias Response = SubscriptionPromotionalOfferPricesResponse

    public var path: String {
        return "/v1/subscriptionPromotionalOffers/\(id)/prices"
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
            URLQueryItem(name: "filter[territory]", value: parameters.filter[.territory]?.joined(separator: ",")),
            URLQueryItem(name: "fields[subscriptionPromotionalOfferPrices]", value: parameters.fields[.subscriptionPromotionalOfferPrices]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[territories]", value: parameters.fields[.territories]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[subscriptionPricePoints]", value: parameters.fields[.subscriptionPricePoints]?.map(\.rawValue).joined(separator: ",")),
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

    /// - 200: List of SubscriptionPromotionalOfferPrices
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(SubscriptionPromotionalOfferPricesResponse.self, from: data)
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

        /// comma-separated list of relationships to include
        public var include: [Include]?

        public init(
            limit: Int? = nil,
            include: [Include]? = nil
        ) {
            self.limit = limit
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

        public struct FieldsSubscriptionPromotionalOfferPrices: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var territory: Self { Self(rawValue: "territory") }
            public static var subscriptionPricePoint: Self { Self(rawValue: "subscriptionPricePoint") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public enum FieldsTerritories: String, Hashable, Codable, Sendable {
            case currency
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

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var territory: Self { Self(rawValue: "territory") }
            public static var subscriptionPricePoint: Self { Self(rawValue: "subscriptionPricePoint") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == SubscriptionPromotionalOffersPricesGetToManyRelated.Parameters.Filter {
    /// filter by id(s) of related 'territory'
    public static var territory: RelationKey<SubscriptionPromotionalOffersPricesGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[territory]"))
    }
}

extension RelationKey where Group == SubscriptionPromotionalOffersPricesGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type subscriptionPromotionalOfferPrices
    public static var subscriptionPromotionalOfferPrices: RelationKey<SubscriptionPromotionalOffersPricesGetToManyRelated.Parameters.Fields, [SubscriptionPromotionalOffersPricesGetToManyRelated.Parameters.FieldsSubscriptionPromotionalOfferPrices]?> {
        .init(Relation(key: "fields[subscriptionPromotionalOfferPrices]"))
    }
}

extension RelationKey where Group == SubscriptionPromotionalOffersPricesGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type territories
    public static var territories: RelationKey<SubscriptionPromotionalOffersPricesGetToManyRelated.Parameters.Fields, [SubscriptionPromotionalOffersPricesGetToManyRelated.Parameters.FieldsTerritories]?> {
        .init(Relation(key: "fields[territories]"))
    }
}

extension RelationKey where Group == SubscriptionPromotionalOffersPricesGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type subscriptionPricePoints
    public static var subscriptionPricePoints: RelationKey<SubscriptionPromotionalOffersPricesGetToManyRelated.Parameters.Fields, [SubscriptionPromotionalOffersPricesGetToManyRelated.Parameters.FieldsSubscriptionPricePoints]?> {
        .init(Relation(key: "fields[subscriptionPricePoints]"))
    }
}
