import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct SubscriptionsPricesGetToManyRelated: Endpoint {
    public typealias Response = SubscriptionPricesResponse

    public var path: String {
        return "/v1/subscriptions/\(id)/prices"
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
            URLQueryItem(name: "filter[planType]", value: parameters.filter[.planType]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[subscriptionPricePoint]", value: parameters.filter[.subscriptionPricePoint]?.joined(separator: ",")),
            URLQueryItem(name: "filter[territory]", value: parameters.filter[.territory]?.joined(separator: ",")),
            URLQueryItem(name: "fields[subscriptionPrices]", value: parameters.fields[.subscriptionPrices]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[territories]", value: parameters.fields[.territories]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[subscriptionPricePoints]", value: parameters.fields[.subscriptionPricePoints]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[subscriptionPriceTiers]", value: parameters.fields[.subscriptionPriceTiers]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit[].map { String($0) }),
            URLQueryItem(name: "limit[additionalPriceTiers]", value: parameters.limit[.additionalPriceTiers].map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of SubscriptionPrices
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(SubscriptionPricesResponse.self, from: data)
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

        public struct FilterPlanType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var monthly: Self { Self(rawValue: "MONTHLY") }
            public static var upfront: Self { Self(rawValue: "UPFRONT") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsSubscriptionPrices: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var startDate: Self { Self(rawValue: "startDate") }
            public static var preserved: Self { Self(rawValue: "preserved") }
            public static var planType: Self { Self(rawValue: "planType") }
            public static var territory: Self { Self(rawValue: "territory") }
            public static var subscriptionPricePoint: Self { Self(rawValue: "subscriptionPricePoint") }
            public static var additionalPriceTiers: Self { Self(rawValue: "additionalPriceTiers") }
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

        public struct FieldsSubscriptionPriceTiers: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var minQuantity: Self { Self(rawValue: "minQuantity") }
            public static var subscriptionPricePoint: Self { Self(rawValue: "subscriptionPricePoint") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var territory: Self { Self(rawValue: "territory") }
            public static var subscriptionPricePoint: Self { Self(rawValue: "subscriptionPricePoint") }
            public static var additionalPriceTiers: Self { Self(rawValue: "additionalPriceTiers") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == SubscriptionsPricesGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'planType'
    public static var planType: RelationKey<SubscriptionsPricesGetToManyRelated.Parameters.Filter, [SubscriptionsPricesGetToManyRelated.Parameters.FilterPlanType]?> {
        .init(Relation(key: "filter[planType]"))
    }
}

extension RelationKey where Group == SubscriptionsPricesGetToManyRelated.Parameters.Filter {
    /// filter by id(s) of related 'subscriptionPricePoint'
    public static var subscriptionPricePoint: RelationKey<SubscriptionsPricesGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[subscriptionPricePoint]"))
    }
}

extension RelationKey where Group == SubscriptionsPricesGetToManyRelated.Parameters.Filter {
    /// filter by id(s) of related 'territory'
    public static var territory: RelationKey<SubscriptionsPricesGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[territory]"))
    }
}

extension RelationKey where Group == SubscriptionsPricesGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type subscriptionPrices
    public static var subscriptionPrices: RelationKey<SubscriptionsPricesGetToManyRelated.Parameters.Fields, [SubscriptionsPricesGetToManyRelated.Parameters.FieldsSubscriptionPrices]?> {
        .init(Relation(key: "fields[subscriptionPrices]"))
    }
}

extension RelationKey where Group == SubscriptionsPricesGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type territories
    public static var territories: RelationKey<SubscriptionsPricesGetToManyRelated.Parameters.Fields, [SubscriptionsPricesGetToManyRelated.Parameters.FieldsTerritories]?> {
        .init(Relation(key: "fields[territories]"))
    }
}

extension RelationKey where Group == SubscriptionsPricesGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type subscriptionPricePoints
    public static var subscriptionPricePoints: RelationKey<SubscriptionsPricesGetToManyRelated.Parameters.Fields, [SubscriptionsPricesGetToManyRelated.Parameters.FieldsSubscriptionPricePoints]?> {
        .init(Relation(key: "fields[subscriptionPricePoints]"))
    }
}

extension RelationKey where Group == SubscriptionsPricesGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type subscriptionPriceTiers
    public static var subscriptionPriceTiers: RelationKey<SubscriptionsPricesGetToManyRelated.Parameters.Fields, [SubscriptionsPricesGetToManyRelated.Parameters.FieldsSubscriptionPriceTiers]?> {
        .init(Relation(key: "fields[subscriptionPriceTiers]"))
    }
}

extension RelationKey where Group == SubscriptionsPricesGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related additionalPriceTiers returned (when they are included)
    public static var additionalPriceTiers: RelationKey<SubscriptionsPricesGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[additionalPriceTiers]"))
    }
}
