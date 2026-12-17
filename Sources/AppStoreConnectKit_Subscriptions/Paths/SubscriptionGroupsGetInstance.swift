import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct SubscriptionGroupsGetInstance: Endpoint {
    public typealias Response = SubscriptionGroupResponse

    public var path: String {
        return "/v1/subscriptionGroups/\(id)"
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
            URLQueryItem(name: "fields[subscriptionGroups]", value: parameters.fields[.subscriptionGroups]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[subscriptions]", value: parameters.fields[.subscriptions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[subscriptionGroupLocalizations]", value: parameters.fields[.subscriptionGroupLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[subscriptionGroupVersions]", value: parameters.fields[.subscriptionGroupVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit[subscriptionGroupLocalizations]", value: parameters.limit[.subscriptionGroupLocalizations].map { String($0) }),
            URLQueryItem(name: "limit[subscriptions]", value: parameters.limit[.subscriptions].map { String($0) }),
            URLQueryItem(name: "limit[versions]", value: parameters.limit[.versions].map { String($0) }),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: Single SubscriptionGroup
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(SubscriptionGroupResponse.self, from: data)
        case 400, 401, 403, 404, 429:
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

        public struct Limit: Hashable, Sendable {
            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<Limit, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
        }

        public struct FieldsSubscriptionGroups: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var referenceName: Self { Self(rawValue: "referenceName") }
            public static var subscriptions: Self { Self(rawValue: "subscriptions") }
            public static var subscriptionGroupLocalizations: Self { Self(rawValue: "subscriptionGroupLocalizations") }
            public static var versions: Self { Self(rawValue: "versions") }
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

        public struct FieldsSubscriptionGroupLocalizations: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var customAppName: Self { Self(rawValue: "customAppName") }
            public static var locale: Self { Self(rawValue: "locale") }
            public static var state: Self { Self(rawValue: "state") }
            public static var subscriptionGroup: Self { Self(rawValue: "subscriptionGroup") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsSubscriptionGroupVersions: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var version: Self { Self(rawValue: "version") }
            public static var state: Self { Self(rawValue: "state") }
            public static var subscriptionGroup: Self { Self(rawValue: "subscriptionGroup") }
            public static var localizations: Self { Self(rawValue: "localizations") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var subscriptions: Self { Self(rawValue: "subscriptions") }
            public static var subscriptionGroupLocalizations: Self { Self(rawValue: "subscriptionGroupLocalizations") }
            public static var versions: Self { Self(rawValue: "versions") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == SubscriptionGroupsGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type subscriptionGroups
    public static var subscriptionGroups: RelationKey<SubscriptionGroupsGetInstance.Parameters.Fields, [SubscriptionGroupsGetInstance.Parameters.FieldsSubscriptionGroups]?> {
        .init(Relation(key: "fields[subscriptionGroups]"))
    }
}

extension RelationKey where Group == SubscriptionGroupsGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type subscriptions
    public static var subscriptions: RelationKey<SubscriptionGroupsGetInstance.Parameters.Fields, [SubscriptionGroupsGetInstance.Parameters.FieldsSubscriptions]?> {
        .init(Relation(key: "fields[subscriptions]"))
    }
}

extension RelationKey where Group == SubscriptionGroupsGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type subscriptionGroupLocalizations
    public static var subscriptionGroupLocalizations: RelationKey<SubscriptionGroupsGetInstance.Parameters.Fields, [SubscriptionGroupsGetInstance.Parameters.FieldsSubscriptionGroupLocalizations]?> {
        .init(Relation(key: "fields[subscriptionGroupLocalizations]"))
    }
}

extension RelationKey where Group == SubscriptionGroupsGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type subscriptionGroupVersions
    public static var subscriptionGroupVersions: RelationKey<SubscriptionGroupsGetInstance.Parameters.Fields, [SubscriptionGroupsGetInstance.Parameters.FieldsSubscriptionGroupVersions]?> {
        .init(Relation(key: "fields[subscriptionGroupVersions]"))
    }
}

extension RelationKey where Group == SubscriptionGroupsGetInstance.Parameters.Limit {
    /// maximum number of related subscriptionGroupLocalizations returned (when they are included)
    public static var subscriptionGroupLocalizations: RelationKey<SubscriptionGroupsGetInstance.Parameters.Limit, Int?> {
        .init(Relation(key: "limit[subscriptionGroupLocalizations]"))
    }
}

extension RelationKey where Group == SubscriptionGroupsGetInstance.Parameters.Limit {
    /// maximum number of related subscriptions returned (when they are included)
    public static var subscriptions: RelationKey<SubscriptionGroupsGetInstance.Parameters.Limit, Int?> {
        .init(Relation(key: "limit[subscriptions]"))
    }
}

extension RelationKey where Group == SubscriptionGroupsGetInstance.Parameters.Limit {
    /// maximum number of related versions returned (when they are included)
    public static var versions: RelationKey<SubscriptionGroupsGetInstance.Parameters.Limit, Int?> {
        .init(Relation(key: "limit[versions]"))
    }
}
