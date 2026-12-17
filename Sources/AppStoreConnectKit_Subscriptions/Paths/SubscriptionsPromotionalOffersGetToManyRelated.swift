import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct SubscriptionsPromotionalOffersGetToManyRelated: Endpoint {
    public typealias Response = SubscriptionPromotionalOffersResponse

    public var path: String {
        return "/v1/subscriptions/\(id)/promotionalOffers"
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
            URLQueryItem(name: "fields[subscriptionPromotionalOffers]", value: parameters.fields[.subscriptionPromotionalOffers]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[subscriptions]", value: parameters.fields[.subscriptions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[subscriptionPromotionalOfferPrices]", value: parameters.fields[.subscriptionPromotionalOfferPrices]?.map(\.rawValue).joined(separator: ",")),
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

    /// - 200: List of SubscriptionPromotionalOffers
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(SubscriptionPromotionalOffersResponse.self, from: data)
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

        public struct FieldsSubscriptionPromotionalOffers: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var duration: Self { Self(rawValue: "duration") }
            public static var name: Self { Self(rawValue: "name") }
            public static var numberOfPeriods: Self { Self(rawValue: "numberOfPeriods") }
            public static var offerCode: Self { Self(rawValue: "offerCode") }
            public static var offerMode: Self { Self(rawValue: "offerMode") }
            public static var targetSubscriptionPlanType: Self { Self(rawValue: "targetSubscriptionPlanType") }
            public static var subscription: Self { Self(rawValue: "subscription") }
            public static var prices: Self { Self(rawValue: "prices") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsSubscriptions: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var productId: Self { Self(rawValue: "productId") }
            public static var familySharable: Self { Self(rawValue: "familySharable") }
            public static var state: Self { Self(rawValue: "state") }
            public static var subscriptionPeriod: Self { Self(rawValue: "subscriptionPeriod") }
            public static var reviewNote: Self { Self(rawValue: "reviewNote") }
            public static var groupLevel: Self { Self(rawValue: "groupLevel") }
            public static var multiSeatStatus: Self { Self(rawValue: "multiSeatStatus") }
            public static var marketSettings: Self { Self(rawValue: "marketSettings") }
            public static var subscriptionLocalizations: Self { Self(rawValue: "subscriptionLocalizations") }
            public static var appStoreReviewScreenshot: Self { Self(rawValue: "appStoreReviewScreenshot") }
            public static var group: Self { Self(rawValue: "group") }
            public static var introductoryOffers: Self { Self(rawValue: "introductoryOffers") }
            public static var promotionalOffers: Self { Self(rawValue: "promotionalOffers") }
            public static var offerCodes: Self { Self(rawValue: "offerCodes") }
            public static var prices: Self { Self(rawValue: "prices") }
            public static var pricePoints: Self { Self(rawValue: "pricePoints") }
            public static var promotedPurchase: Self { Self(rawValue: "promotedPurchase") }
            public static var subscriptionAvailability: Self { Self(rawValue: "subscriptionAvailability") }
            public static var winBackOffers: Self { Self(rawValue: "winBackOffers") }
            public static var images: Self { Self(rawValue: "images") }
            public static var planAvailabilities: Self { Self(rawValue: "planAvailabilities") }
            public static var versions: Self { Self(rawValue: "versions") }
            public static var retentionOffers: Self { Self(rawValue: "retentionOffers") }
            public static var retentionMessage: Self { Self(rawValue: "retentionMessage") }
            public static var retentionMessageOffers: Self { Self(rawValue: "retentionMessageOffers") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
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

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var subscription: Self { Self(rawValue: "subscription") }
            public static var prices: Self { Self(rawValue: "prices") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == SubscriptionsPromotionalOffersGetToManyRelated.Parameters.Filter {
    /// filter by territory
    public static var territory: RelationKey<SubscriptionsPromotionalOffersGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[territory]"))
    }
}

extension RelationKey where Group == SubscriptionsPromotionalOffersGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type subscriptionPromotionalOffers
    public static var subscriptionPromotionalOffers: RelationKey<SubscriptionsPromotionalOffersGetToManyRelated.Parameters.Fields, [SubscriptionsPromotionalOffersGetToManyRelated.Parameters.FieldsSubscriptionPromotionalOffers]?> {
        .init(Relation(key: "fields[subscriptionPromotionalOffers]"))
    }
}

extension RelationKey where Group == SubscriptionsPromotionalOffersGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type subscriptions
    public static var subscriptions: RelationKey<SubscriptionsPromotionalOffersGetToManyRelated.Parameters.Fields, [SubscriptionsPromotionalOffersGetToManyRelated.Parameters.FieldsSubscriptions]?> {
        .init(Relation(key: "fields[subscriptions]"))
    }
}

extension RelationKey where Group == SubscriptionsPromotionalOffersGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type subscriptionPromotionalOfferPrices
    public static var subscriptionPromotionalOfferPrices: RelationKey<SubscriptionsPromotionalOffersGetToManyRelated.Parameters.Fields, [SubscriptionsPromotionalOffersGetToManyRelated.Parameters.FieldsSubscriptionPromotionalOfferPrices]?> {
        .init(Relation(key: "fields[subscriptionPromotionalOfferPrices]"))
    }
}

extension RelationKey where Group == SubscriptionsPromotionalOffersGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related prices returned (when they are included)
    public static var prices: RelationKey<SubscriptionsPromotionalOffersGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[prices]"))
    }
}
