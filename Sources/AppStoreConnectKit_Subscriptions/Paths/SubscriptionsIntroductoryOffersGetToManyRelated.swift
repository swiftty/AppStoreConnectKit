import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct SubscriptionsIntroductoryOffersGetToManyRelated: Endpoint {
    public typealias Response = SubscriptionIntroductoryOffersResponse

    public var path: String {
        return "/v1/subscriptions/\(id)/introductoryOffers"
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
            URLQueryItem(name: "fields[subscriptionIntroductoryOffers]", value: parameters.fields[.subscriptionIntroductoryOffers]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[subscriptions]", value: parameters.fields[.subscriptions]?.map(\.rawValue).joined(separator: ",")),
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

    /// - 200: List of SubscriptionIntroductoryOffers
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(SubscriptionIntroductoryOffersResponse.self, from: data)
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

        public struct FieldsSubscriptionIntroductoryOffers: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var startDate: Self { Self(rawValue: "startDate") }
            public static var endDate: Self { Self(rawValue: "endDate") }
            public static var duration: Self { Self(rawValue: "duration") }
            public static var offerMode: Self { Self(rawValue: "offerMode") }
            public static var numberOfPeriods: Self { Self(rawValue: "numberOfPeriods") }
            public static var targetSubscriptionPlanType: Self { Self(rawValue: "targetSubscriptionPlanType") }
            public static var subscription: Self { Self(rawValue: "subscription") }
            public static var territory: Self { Self(rawValue: "territory") }
            public static var subscriptionPricePoint: Self { Self(rawValue: "subscriptionPricePoint") }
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
            public static var subscription: Self { Self(rawValue: "subscription") }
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

extension RelationKey where Group == SubscriptionsIntroductoryOffersGetToManyRelated.Parameters.Filter {
    /// filter by id(s) of related 'territory'
    public static var territory: RelationKey<SubscriptionsIntroductoryOffersGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[territory]"))
    }
}

extension RelationKey where Group == SubscriptionsIntroductoryOffersGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type subscriptionIntroductoryOffers
    public static var subscriptionIntroductoryOffers: RelationKey<SubscriptionsIntroductoryOffersGetToManyRelated.Parameters.Fields, [SubscriptionsIntroductoryOffersGetToManyRelated.Parameters.FieldsSubscriptionIntroductoryOffers]?> {
        .init(Relation(key: "fields[subscriptionIntroductoryOffers]"))
    }
}

extension RelationKey where Group == SubscriptionsIntroductoryOffersGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type subscriptions
    public static var subscriptions: RelationKey<SubscriptionsIntroductoryOffersGetToManyRelated.Parameters.Fields, [SubscriptionsIntroductoryOffersGetToManyRelated.Parameters.FieldsSubscriptions]?> {
        .init(Relation(key: "fields[subscriptions]"))
    }
}

extension RelationKey where Group == SubscriptionsIntroductoryOffersGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type territories
    public static var territories: RelationKey<SubscriptionsIntroductoryOffersGetToManyRelated.Parameters.Fields, [SubscriptionsIntroductoryOffersGetToManyRelated.Parameters.FieldsTerritories]?> {
        .init(Relation(key: "fields[territories]"))
    }
}

extension RelationKey where Group == SubscriptionsIntroductoryOffersGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type subscriptionPricePoints
    public static var subscriptionPricePoints: RelationKey<SubscriptionsIntroductoryOffersGetToManyRelated.Parameters.Fields, [SubscriptionsIntroductoryOffersGetToManyRelated.Parameters.FieldsSubscriptionPricePoints]?> {
        .init(Relation(key: "fields[subscriptionPricePoints]"))
    }
}
