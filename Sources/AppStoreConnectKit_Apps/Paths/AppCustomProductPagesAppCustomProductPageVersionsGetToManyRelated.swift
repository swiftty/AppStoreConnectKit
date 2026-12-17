import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AppCustomProductPagesAppCustomProductPageVersionsGetToManyRelated: Endpoint {
    public typealias Response = AppCustomProductPageVersionsResponse

    public var path: String {
        return "/v1/appCustomProductPages/\(id)/appCustomProductPageVersions"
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
            URLQueryItem(name: "fields[appCustomProductPageVersions]", value: parameters.fields[.appCustomProductPageVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appCustomProductPages]", value: parameters.fields[.appCustomProductPages]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appCustomProductPageLocalizations]", value: parameters.fields[.appCustomProductPageLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit[].map { String($0) }),
            URLQueryItem(name: "limit[appCustomProductPageLocalizations]", value: parameters.limit[.appCustomProductPageLocalizations].map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of AppCustomProductPageVersions
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(AppCustomProductPageVersionsResponse.self, from: data)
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
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppCustomProductPageVersions: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var version: Self { Self(rawValue: "version") }
            public static var state: Self { Self(rawValue: "state") }
            public static var deepLink: Self { Self(rawValue: "deepLink") }
            public static var appCustomProductPage: Self { Self(rawValue: "appCustomProductPage") }
            public static var appCustomProductPageLocalizations: Self { Self(rawValue: "appCustomProductPageLocalizations") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppCustomProductPages: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var url: Self { Self(rawValue: "url") }
            public static var visible: Self { Self(rawValue: "visible") }
            public static var app: Self { Self(rawValue: "app") }
            public static var appCustomProductPageVersions: Self { Self(rawValue: "appCustomProductPageVersions") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppCustomProductPageLocalizations: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var locale: Self { Self(rawValue: "locale") }
            public static var promotionalText: Self { Self(rawValue: "promotionalText") }
            public static var appCustomProductPageVersion: Self { Self(rawValue: "appCustomProductPageVersion") }
            public static var appScreenshotSets: Self { Self(rawValue: "appScreenshotSets") }
            public static var appPreviewSets: Self { Self(rawValue: "appPreviewSets") }
            public static var searchKeywords: Self { Self(rawValue: "searchKeywords") }
            public static var placements: Self { Self(rawValue: "placements") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var appCustomProductPage: Self { Self(rawValue: "appCustomProductPage") }
            public static var appCustomProductPageLocalizations: Self { Self(rawValue: "appCustomProductPageLocalizations") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == AppCustomProductPagesAppCustomProductPageVersionsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'state'
    public static var state: RelationKey<AppCustomProductPagesAppCustomProductPageVersionsGetToManyRelated.Parameters.Filter, [AppCustomProductPagesAppCustomProductPageVersionsGetToManyRelated.Parameters.FilterState]?> {
        .init(Relation(key: "filter[state]"))
    }
}

extension RelationKey where Group == AppCustomProductPagesAppCustomProductPageVersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appCustomProductPageVersions
    public static var appCustomProductPageVersions: RelationKey<AppCustomProductPagesAppCustomProductPageVersionsGetToManyRelated.Parameters.Fields, [AppCustomProductPagesAppCustomProductPageVersionsGetToManyRelated.Parameters.FieldsAppCustomProductPageVersions]?> {
        .init(Relation(key: "fields[appCustomProductPageVersions]"))
    }
}

extension RelationKey where Group == AppCustomProductPagesAppCustomProductPageVersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appCustomProductPages
    public static var appCustomProductPages: RelationKey<AppCustomProductPagesAppCustomProductPageVersionsGetToManyRelated.Parameters.Fields, [AppCustomProductPagesAppCustomProductPageVersionsGetToManyRelated.Parameters.FieldsAppCustomProductPages]?> {
        .init(Relation(key: "fields[appCustomProductPages]"))
    }
}

extension RelationKey where Group == AppCustomProductPagesAppCustomProductPageVersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appCustomProductPageLocalizations
    public static var appCustomProductPageLocalizations: RelationKey<AppCustomProductPagesAppCustomProductPageVersionsGetToManyRelated.Parameters.Fields, [AppCustomProductPagesAppCustomProductPageVersionsGetToManyRelated.Parameters.FieldsAppCustomProductPageLocalizations]?> {
        .init(Relation(key: "fields[appCustomProductPageLocalizations]"))
    }
}

extension RelationKey where Group == AppCustomProductPagesAppCustomProductPageVersionsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related appCustomProductPageLocalizations returned (when they are included)
    public static var appCustomProductPageLocalizations: RelationKey<AppCustomProductPagesAppCustomProductPageVersionsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[appCustomProductPageLocalizations]"))
    }
}
