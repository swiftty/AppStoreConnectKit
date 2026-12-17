import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AppCustomProductPageLocalizationsSearchKeywordsGetToManyRelated: Endpoint {
    public typealias Response = AppKeywordsResponse

    public var path: String {
        return "/v1/appCustomProductPageLocalizations/\(id)/searchKeywords"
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
            URLQueryItem(name: "filter[platform]", value: parameters.filter[.platform]?.joined(separator: ",")),
            URLQueryItem(name: "filter[locale]", value: parameters.filter[.locale]?.joined(separator: ",")),
            URLQueryItem(name: "fields[appKeywords]", value: parameters.fields[.appKeywords]?.joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit.map { String($0) }),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of AppKeywords
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(AppKeywordsResponse.self, from: data)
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

        public init(limit: Int? = nil) {
            self.limit = limit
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
    }
}

extension RelationKey where Group == AppCustomProductPageLocalizationsSearchKeywordsGetToManyRelated.Parameters.Filter {
    /// filter by platform
    public static var platform: RelationKey<AppCustomProductPageLocalizationsSearchKeywordsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[platform]"))
    }
}

extension RelationKey where Group == AppCustomProductPageLocalizationsSearchKeywordsGetToManyRelated.Parameters.Filter {
    /// filter by locale
    public static var locale: RelationKey<AppCustomProductPageLocalizationsSearchKeywordsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[locale]"))
    }
}

extension RelationKey where Group == AppCustomProductPageLocalizationsSearchKeywordsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appKeywords
    public static var appKeywords: RelationKey<AppCustomProductPageLocalizationsSearchKeywordsGetToManyRelated.Parameters.Fields, [String]?> {
        .init(Relation(key: "fields[appKeywords]"))
    }
}
