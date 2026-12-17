import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct SubscriptionsWinBackOffersGetToManyRelated: Endpoint {
    public typealias Response = WinBackOffersResponse

    public var path: String {
        return "/v1/subscriptions/\(id)/winBackOffers"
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
            URLQueryItem(name: "fields[winBackOffers]", value: parameters.fields[.winBackOffers]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[winBackOfferPrices]", value: parameters.fields[.winBackOfferPrices]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit[].map { String($0) }),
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

    /// - 200: List of WinBackOffers
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(WinBackOffersResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var fields: Fields = Fields()

        public var limit: LimitValue = LimitValue()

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

        public struct FieldsWinBackOffers: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var referenceName: Self { Self(rawValue: "referenceName") }
            public static var offerId: Self { Self(rawValue: "offerId") }
            public static var duration: Self { Self(rawValue: "duration") }
            public static var offerMode: Self { Self(rawValue: "offerMode") }
            public static var periodCount: Self { Self(rawValue: "periodCount") }
            public static var customerEligibilityPaidSubscriptionDurationInMonths: Self { Self(rawValue: "customerEligibilityPaidSubscriptionDurationInMonths") }
            public static var customerEligibilityTimeSinceLastSubscribedInMonths: Self { Self(rawValue: "customerEligibilityTimeSinceLastSubscribedInMonths") }
            public static var customerEligibilityWaitBetweenOffersInMonths: Self { Self(rawValue: "customerEligibilityWaitBetweenOffersInMonths") }
            public static var startDate: Self { Self(rawValue: "startDate") }
            public static var endDate: Self { Self(rawValue: "endDate") }
            public static var priority: Self { Self(rawValue: "priority") }
            public static var promotionIntent: Self { Self(rawValue: "promotionIntent") }
            public static var targetSubscriptionPlanType: Self { Self(rawValue: "targetSubscriptionPlanType") }
            public static var prices: Self { Self(rawValue: "prices") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsWinBackOfferPrices: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var territory: Self { Self(rawValue: "territory") }
            public static var subscriptionPricePoint: Self { Self(rawValue: "subscriptionPricePoint") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public enum Include: String, Hashable, Codable, Sendable {
            case prices
        }
    }
}

extension RelationKey where Group == SubscriptionsWinBackOffersGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type winBackOffers
    public static var winBackOffers: RelationKey<SubscriptionsWinBackOffersGetToManyRelated.Parameters.Fields, [SubscriptionsWinBackOffersGetToManyRelated.Parameters.FieldsWinBackOffers]?> {
        .init(Relation(key: "fields[winBackOffers]"))
    }
}

extension RelationKey where Group == SubscriptionsWinBackOffersGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type winBackOfferPrices
    public static var winBackOfferPrices: RelationKey<SubscriptionsWinBackOffersGetToManyRelated.Parameters.Fields, [SubscriptionsWinBackOffersGetToManyRelated.Parameters.FieldsWinBackOfferPrices]?> {
        .init(Relation(key: "fields[winBackOfferPrices]"))
    }
}

extension RelationKey where Group == SubscriptionsWinBackOffersGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related prices returned (when they are included)
    public static var prices: RelationKey<SubscriptionsWinBackOffersGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[prices]"))
    }
}
