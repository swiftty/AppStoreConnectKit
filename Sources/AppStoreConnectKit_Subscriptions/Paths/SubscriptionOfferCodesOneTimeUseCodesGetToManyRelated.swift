import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct SubscriptionOfferCodesOneTimeUseCodesGetToManyRelated: Endpoint {
    public typealias Response = SubscriptionOfferCodeOneTimeUseCodesResponse

    public var path: String {
        return "/v1/subscriptionOfferCodes/\(id)/oneTimeUseCodes"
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
            URLQueryItem(name: "fields[subscriptionOfferCodeOneTimeUseCodes]", value: parameters.fields[.subscriptionOfferCodeOneTimeUseCodes]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[subscriptionOfferCodes]", value: parameters.fields[.subscriptionOfferCodes]?.map(\.rawValue).joined(separator: ",")),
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

    /// - 200: List of SubscriptionOfferCodeOneTimeUseCodes
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(SubscriptionOfferCodeOneTimeUseCodesResponse.self, from: data)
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

        public struct FieldsSubscriptionOfferCodeOneTimeUseCodes: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var numberOfCodes: Self { Self(rawValue: "numberOfCodes") }
            public static var createdDate: Self { Self(rawValue: "createdDate") }
            public static var expirationDate: Self { Self(rawValue: "expirationDate") }
            public static var active: Self { Self(rawValue: "active") }
            public static var environment: Self { Self(rawValue: "environment") }
            public static var offerCode: Self { Self(rawValue: "offerCode") }
            public static var values: Self { Self(rawValue: "values") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsSubscriptionOfferCodes: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var customerEligibilities: Self { Self(rawValue: "customerEligibilities") }
            public static var offerEligibility: Self { Self(rawValue: "offerEligibility") }
            public static var duration: Self { Self(rawValue: "duration") }
            public static var offerMode: Self { Self(rawValue: "offerMode") }
            public static var numberOfPeriods: Self { Self(rawValue: "numberOfPeriods") }
            public static var totalNumberOfCodes: Self { Self(rawValue: "totalNumberOfCodes") }
            public static var productionCodeCount: Self { Self(rawValue: "productionCodeCount") }
            public static var sandboxCodeCount: Self { Self(rawValue: "sandboxCodeCount") }
            public static var active: Self { Self(rawValue: "active") }
            public static var autoRenewEnabled: Self { Self(rawValue: "autoRenewEnabled") }
            public static var targetSubscriptionPlanType: Self { Self(rawValue: "targetSubscriptionPlanType") }
            public static var subscription: Self { Self(rawValue: "subscription") }
            public static var oneTimeUseCodes: Self { Self(rawValue: "oneTimeUseCodes") }
            public static var customCodes: Self { Self(rawValue: "customCodes") }
            public static var prices: Self { Self(rawValue: "prices") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public enum Include: String, Hashable, Codable, Sendable {
            case offerCode
        }
    }
}

extension RelationKey where Group == SubscriptionOfferCodesOneTimeUseCodesGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type subscriptionOfferCodeOneTimeUseCodes
    public static var subscriptionOfferCodeOneTimeUseCodes: RelationKey<SubscriptionOfferCodesOneTimeUseCodesGetToManyRelated.Parameters.Fields, [SubscriptionOfferCodesOneTimeUseCodesGetToManyRelated.Parameters.FieldsSubscriptionOfferCodeOneTimeUseCodes]?> {
        .init(Relation(key: "fields[subscriptionOfferCodeOneTimeUseCodes]"))
    }
}

extension RelationKey where Group == SubscriptionOfferCodesOneTimeUseCodesGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type subscriptionOfferCodes
    public static var subscriptionOfferCodes: RelationKey<SubscriptionOfferCodesOneTimeUseCodesGetToManyRelated.Parameters.Fields, [SubscriptionOfferCodesOneTimeUseCodesGetToManyRelated.Parameters.FieldsSubscriptionOfferCodes]?> {
        .init(Relation(key: "fields[subscriptionOfferCodes]"))
    }
}
