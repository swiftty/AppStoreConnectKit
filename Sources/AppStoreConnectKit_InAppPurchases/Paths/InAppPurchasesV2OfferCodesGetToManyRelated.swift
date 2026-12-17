import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct InAppPurchasesV2OfferCodesGetToManyRelated: Endpoint {
    public typealias Response = InAppPurchaseOfferCodesResponse

    public var path: String {
        return "/v2/inAppPurchases/\(id)/offerCodes"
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
            URLQueryItem(name: "fields[inAppPurchaseOfferCodes]", value: parameters.fields[.inAppPurchaseOfferCodes]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[inAppPurchaseOfferCodeOneTimeUseCodes]", value: parameters.fields[.inAppPurchaseOfferCodeOneTimeUseCodes]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[inAppPurchaseOfferCodeCustomCodes]", value: parameters.fields[.inAppPurchaseOfferCodeCustomCodes]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[inAppPurchaseOfferPrices]", value: parameters.fields[.inAppPurchaseOfferPrices]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit[].map { String($0) }),
            URLQueryItem(name: "limit[oneTimeUseCodes]", value: parameters.limit[.oneTimeUseCodes].map { String($0) }),
            URLQueryItem(name: "limit[customCodes]", value: parameters.limit[.customCodes].map { String($0) }),
            URLQueryItem(name: "limit[prices]", value: parameters.limit[.prices].map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of InAppPurchaseOfferCodes
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(InAppPurchaseOfferCodesResponse.self, from: data)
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

        public struct FieldsInAppPurchaseOfferCodes: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var customerEligibilities: Self { Self(rawValue: "customerEligibilities") }
            public static var productionCodeCount: Self { Self(rawValue: "productionCodeCount") }
            public static var sandboxCodeCount: Self { Self(rawValue: "sandboxCodeCount") }
            public static var active: Self { Self(rawValue: "active") }
            public static var oneTimeUseCodes: Self { Self(rawValue: "oneTimeUseCodes") }
            public static var customCodes: Self { Self(rawValue: "customCodes") }
            public static var prices: Self { Self(rawValue: "prices") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsInAppPurchaseOfferCodeOneTimeUseCodes: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var numberOfCodes: Self { Self(rawValue: "numberOfCodes") }
            public static var createdDate: Self { Self(rawValue: "createdDate") }
            public static var expirationDate: Self { Self(rawValue: "expirationDate") }
            public static var active: Self { Self(rawValue: "active") }
            public static var environment: Self { Self(rawValue: "environment") }
            public static var values: Self { Self(rawValue: "values") }
            public static var createdByActor: Self { Self(rawValue: "createdByActor") }
            public static var deactivatedByActor: Self { Self(rawValue: "deactivatedByActor") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsInAppPurchaseOfferCodeCustomCodes: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var customCode: Self { Self(rawValue: "customCode") }
            public static var numberOfCodes: Self { Self(rawValue: "numberOfCodes") }
            public static var createdDate: Self { Self(rawValue: "createdDate") }
            public static var expirationDate: Self { Self(rawValue: "expirationDate") }
            public static var active: Self { Self(rawValue: "active") }
            public static var createdByActor: Self { Self(rawValue: "createdByActor") }
            public static var deactivatedByActor: Self { Self(rawValue: "deactivatedByActor") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsInAppPurchaseOfferPrices: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var territory: Self { Self(rawValue: "territory") }
            public static var pricePoint: Self { Self(rawValue: "pricePoint") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var oneTimeUseCodes: Self { Self(rawValue: "oneTimeUseCodes") }
            public static var customCodes: Self { Self(rawValue: "customCodes") }
            public static var prices: Self { Self(rawValue: "prices") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == InAppPurchasesV2OfferCodesGetToManyRelated.Parameters.Filter {
    /// filter by territory
    public static var territory: RelationKey<InAppPurchasesV2OfferCodesGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[territory]"))
    }
}

extension RelationKey where Group == InAppPurchasesV2OfferCodesGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type inAppPurchaseOfferCodes
    public static var inAppPurchaseOfferCodes: RelationKey<InAppPurchasesV2OfferCodesGetToManyRelated.Parameters.Fields, [InAppPurchasesV2OfferCodesGetToManyRelated.Parameters.FieldsInAppPurchaseOfferCodes]?> {
        .init(Relation(key: "fields[inAppPurchaseOfferCodes]"))
    }
}

extension RelationKey where Group == InAppPurchasesV2OfferCodesGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type inAppPurchaseOfferCodeOneTimeUseCodes
    public static var inAppPurchaseOfferCodeOneTimeUseCodes: RelationKey<InAppPurchasesV2OfferCodesGetToManyRelated.Parameters.Fields, [InAppPurchasesV2OfferCodesGetToManyRelated.Parameters.FieldsInAppPurchaseOfferCodeOneTimeUseCodes]?> {
        .init(Relation(key: "fields[inAppPurchaseOfferCodeOneTimeUseCodes]"))
    }
}

extension RelationKey where Group == InAppPurchasesV2OfferCodesGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type inAppPurchaseOfferCodeCustomCodes
    public static var inAppPurchaseOfferCodeCustomCodes: RelationKey<InAppPurchasesV2OfferCodesGetToManyRelated.Parameters.Fields, [InAppPurchasesV2OfferCodesGetToManyRelated.Parameters.FieldsInAppPurchaseOfferCodeCustomCodes]?> {
        .init(Relation(key: "fields[inAppPurchaseOfferCodeCustomCodes]"))
    }
}

extension RelationKey where Group == InAppPurchasesV2OfferCodesGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type inAppPurchaseOfferPrices
    public static var inAppPurchaseOfferPrices: RelationKey<InAppPurchasesV2OfferCodesGetToManyRelated.Parameters.Fields, [InAppPurchasesV2OfferCodesGetToManyRelated.Parameters.FieldsInAppPurchaseOfferPrices]?> {
        .init(Relation(key: "fields[inAppPurchaseOfferPrices]"))
    }
}

extension RelationKey where Group == InAppPurchasesV2OfferCodesGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related oneTimeUseCodes returned (when they are included)
    public static var oneTimeUseCodes: RelationKey<InAppPurchasesV2OfferCodesGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[oneTimeUseCodes]"))
    }
}

extension RelationKey where Group == InAppPurchasesV2OfferCodesGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related customCodes returned (when they are included)
    public static var customCodes: RelationKey<InAppPurchasesV2OfferCodesGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[customCodes]"))
    }
}

extension RelationKey where Group == InAppPurchasesV2OfferCodesGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related prices returned (when they are included)
    public static var prices: RelationKey<InAppPurchasesV2OfferCodesGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[prices]"))
    }
}
