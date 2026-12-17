import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AppInfosAppInfoLocalizationsGetToManyRelated: Endpoint {
    public typealias Response = AppInfoLocalizationsResponse

    public var path: String {
        return "/v1/appInfos/\(id)/appInfoLocalizations"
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
            URLQueryItem(name: "filter[locale]", value: parameters.filter[.locale]?.joined(separator: ",")),
            URLQueryItem(name: "fields[appInfoLocalizations]", value: parameters.fields[.appInfoLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appInfos]", value: parameters.fields[.appInfos]?.map(\.rawValue).joined(separator: ",")),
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

    /// - 200: List of AppInfoLocalizations
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(AppInfoLocalizationsResponse.self, from: data)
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

        public struct FieldsAppInfoLocalizations: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var locale: Self { Self(rawValue: "locale") }
            public static var name: Self { Self(rawValue: "name") }
            public static var subtitle: Self { Self(rawValue: "subtitle") }
            public static var privacyPolicyUrl: Self { Self(rawValue: "privacyPolicyUrl") }
            public static var privacyChoicesUrl: Self { Self(rawValue: "privacyChoicesUrl") }
            public static var privacyPolicyText: Self { Self(rawValue: "privacyPolicyText") }
            public static var appInfo: Self { Self(rawValue: "appInfo") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppInfos: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var appStoreState: Self { Self(rawValue: "appStoreState") }
            public static var state: Self { Self(rawValue: "state") }
            public static var appStoreAgeRating: Self { Self(rawValue: "appStoreAgeRating") }
            public static var australiaAgeRating: Self { Self(rawValue: "australiaAgeRating") }
            public static var brazilAgeRating: Self { Self(rawValue: "brazilAgeRating") }
            public static var brazilAgeRatingV2: Self { Self(rawValue: "brazilAgeRatingV2") }
            public static var franceAgeRating: Self { Self(rawValue: "franceAgeRating") }
            public static var koreaAgeRating: Self { Self(rawValue: "koreaAgeRating") }
            public static var app: Self { Self(rawValue: "app") }
            public static var ageRatingDeclaration: Self { Self(rawValue: "ageRatingDeclaration") }
            public static var appInfoLocalizations: Self { Self(rawValue: "appInfoLocalizations") }
            public static var primaryCategory: Self { Self(rawValue: "primaryCategory") }
            public static var primarySubcategoryOne: Self { Self(rawValue: "primarySubcategoryOne") }
            public static var primarySubcategoryTwo: Self { Self(rawValue: "primarySubcategoryTwo") }
            public static var secondaryCategory: Self { Self(rawValue: "secondaryCategory") }
            public static var secondarySubcategoryOne: Self { Self(rawValue: "secondarySubcategoryOne") }
            public static var secondarySubcategoryTwo: Self { Self(rawValue: "secondarySubcategoryTwo") }
            public static var territoryAgeRatings: Self { Self(rawValue: "territoryAgeRatings") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public enum Include: String, Hashable, Codable, Sendable {
            case appInfo
        }
    }
}

extension RelationKey where Group == AppInfosAppInfoLocalizationsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'locale'
    public static var locale: RelationKey<AppInfosAppInfoLocalizationsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[locale]"))
    }
}

extension RelationKey where Group == AppInfosAppInfoLocalizationsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appInfoLocalizations
    public static var appInfoLocalizations: RelationKey<AppInfosAppInfoLocalizationsGetToManyRelated.Parameters.Fields, [AppInfosAppInfoLocalizationsGetToManyRelated.Parameters.FieldsAppInfoLocalizations]?> {
        .init(Relation(key: "fields[appInfoLocalizations]"))
    }
}

extension RelationKey where Group == AppInfosAppInfoLocalizationsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appInfos
    public static var appInfos: RelationKey<AppInfosAppInfoLocalizationsGetToManyRelated.Parameters.Fields, [AppInfosAppInfoLocalizationsGetToManyRelated.Parameters.FieldsAppInfos]?> {
        .init(Relation(key: "fields[appInfos]"))
    }
}
