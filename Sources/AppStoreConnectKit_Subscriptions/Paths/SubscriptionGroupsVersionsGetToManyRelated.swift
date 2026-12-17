import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct SubscriptionGroupsVersionsGetToManyRelated: Endpoint {
    public typealias Response = SubscriptionGroupVersionsResponse

    public var path: String {
        return "/v1/subscriptionGroups/\(id)/versions"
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
            URLQueryItem(name: "filter[state]", value: parameters.filter[.state]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[subscriptionGroupVersions]", value: parameters.fields[.subscriptionGroupVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[subscriptionGroups]", value: parameters.fields[.subscriptionGroups]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[subscriptionGroupLocalizations]", value: parameters.fields[.subscriptionGroupLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit[].map { String($0) }),
            URLQueryItem(name: "limit[localizations]", value: parameters.limit[.localizations].map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of SubscriptionGroupVersions
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(SubscriptionGroupVersionsResponse.self, from: data)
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

        public struct FilterState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var prepareForSubmission: Self { Self(rawValue: "PREPARE_FOR_SUBMISSION") }
            public static var readyForReview: Self { Self(rawValue: "READY_FOR_REVIEW") }
            public static var waitingForReview: Self { Self(rawValue: "WAITING_FOR_REVIEW") }
            public static var inReview: Self { Self(rawValue: "IN_REVIEW") }
            public static var accepted: Self { Self(rawValue: "ACCEPTED") }
            public static var approved: Self { Self(rawValue: "APPROVED") }
            public static var replacedWithNewVersion: Self { Self(rawValue: "REPLACED_WITH_NEW_VERSION") }
            public static var rejected: Self { Self(rawValue: "REJECTED") }
            public static var developerRejected: Self { Self(rawValue: "DEVELOPER_REJECTED") }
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

        public struct FieldsSubscriptionGroupLocalizations: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var customAppName: Self { Self(rawValue: "customAppName") }
            public static var locale: Self { Self(rawValue: "locale") }
            public static var version: Self { Self(rawValue: "version") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var subscriptionGroup: Self { Self(rawValue: "subscriptionGroup") }
            public static var localizations: Self { Self(rawValue: "localizations") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == SubscriptionGroupsVersionsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'state'
    public static var state: RelationKey<SubscriptionGroupsVersionsGetToManyRelated.Parameters.Filter, [SubscriptionGroupsVersionsGetToManyRelated.Parameters.FilterState]?> {
        .init(Relation(key: "filter[state]"))
    }
}

extension RelationKey where Group == SubscriptionGroupsVersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type subscriptionGroupVersions
    public static var subscriptionGroupVersions: RelationKey<SubscriptionGroupsVersionsGetToManyRelated.Parameters.Fields, [SubscriptionGroupsVersionsGetToManyRelated.Parameters.FieldsSubscriptionGroupVersions]?> {
        .init(Relation(key: "fields[subscriptionGroupVersions]"))
    }
}

extension RelationKey where Group == SubscriptionGroupsVersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type subscriptionGroups
    public static var subscriptionGroups: RelationKey<SubscriptionGroupsVersionsGetToManyRelated.Parameters.Fields, [SubscriptionGroupsVersionsGetToManyRelated.Parameters.FieldsSubscriptionGroups]?> {
        .init(Relation(key: "fields[subscriptionGroups]"))
    }
}

extension RelationKey where Group == SubscriptionGroupsVersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type subscriptionGroupLocalizations
    public static var subscriptionGroupLocalizations: RelationKey<SubscriptionGroupsVersionsGetToManyRelated.Parameters.Fields, [SubscriptionGroupsVersionsGetToManyRelated.Parameters.FieldsSubscriptionGroupLocalizations]?> {
        .init(Relation(key: "fields[subscriptionGroupLocalizations]"))
    }
}

extension RelationKey where Group == SubscriptionGroupsVersionsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related localizations returned (when they are included)
    public static var localizations: RelationKey<SubscriptionGroupsVersionsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[localizations]"))
    }
}
