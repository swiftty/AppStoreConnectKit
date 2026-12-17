import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct InAppPurchasePriceSchedulesAutomaticPricesGetToManyRelated: Endpoint {
    public typealias Response = InAppPurchasePricesResponse

    public var path: String {
        return "/v1/inAppPurchasePriceSchedules/\(id)/automaticPrices"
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
            URLQueryItem(name: "fields[inAppPurchasePrices]", value: parameters.fields[.inAppPurchasePrices]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[inAppPurchasePricePoints]", value: parameters.fields[.inAppPurchasePricePoints]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[territories]", value: parameters.fields[.territories]?.map(\.rawValue).joined(separator: ",")),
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

    /// - 200: List of InAppPurchasePrices
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(InAppPurchasePricesResponse.self, from: data)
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

        public struct FieldsInAppPurchasePrices: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var startDate: Self { Self(rawValue: "startDate") }
            public static var endDate: Self { Self(rawValue: "endDate") }
            public static var manual: Self { Self(rawValue: "manual") }
            public static var inAppPurchasePricePoint: Self { Self(rawValue: "inAppPurchasePricePoint") }
            public static var territory: Self { Self(rawValue: "territory") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsInAppPurchasePricePoints: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var customerPrice: Self { Self(rawValue: "customerPrice") }
            public static var proceeds: Self { Self(rawValue: "proceeds") }
            public static var territory: Self { Self(rawValue: "territory") }
            public static var equalizations: Self { Self(rawValue: "equalizations") }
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
            public static var inAppPurchasePricePoint: Self { Self(rawValue: "inAppPurchasePricePoint") }
            public static var territory: Self { Self(rawValue: "territory") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == InAppPurchasePriceSchedulesAutomaticPricesGetToManyRelated.Parameters.Filter {
    /// filter by id(s) of related 'territory'
    public static var territory: RelationKey<InAppPurchasePriceSchedulesAutomaticPricesGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[territory]"))
    }
}

extension RelationKey where Group == InAppPurchasePriceSchedulesAutomaticPricesGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type inAppPurchasePrices
    public static var inAppPurchasePrices: RelationKey<InAppPurchasePriceSchedulesAutomaticPricesGetToManyRelated.Parameters.Fields, [InAppPurchasePriceSchedulesAutomaticPricesGetToManyRelated.Parameters.FieldsInAppPurchasePrices]?> {
        .init(Relation(key: "fields[inAppPurchasePrices]"))
    }
}

extension RelationKey where Group == InAppPurchasePriceSchedulesAutomaticPricesGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type inAppPurchasePricePoints
    public static var inAppPurchasePricePoints: RelationKey<InAppPurchasePriceSchedulesAutomaticPricesGetToManyRelated.Parameters.Fields, [InAppPurchasePriceSchedulesAutomaticPricesGetToManyRelated.Parameters.FieldsInAppPurchasePricePoints]?> {
        .init(Relation(key: "fields[inAppPurchasePricePoints]"))
    }
}

extension RelationKey where Group == InAppPurchasePriceSchedulesAutomaticPricesGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type territories
    public static var territories: RelationKey<InAppPurchasePriceSchedulesAutomaticPricesGetToManyRelated.Parameters.Fields, [InAppPurchasePriceSchedulesAutomaticPricesGetToManyRelated.Parameters.FieldsTerritories]?> {
        .init(Relation(key: "fields[territories]"))
    }
}
