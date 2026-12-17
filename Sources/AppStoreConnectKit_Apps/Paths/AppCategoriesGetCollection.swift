import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AppCategoriesGetCollection: Endpoint {
    public typealias Response = AppCategoriesResponse

    public var path: String {
        return "/v1/appCategories"
    }

    public var parameters: Parameters = Parameters()

    public init(parameters: Parameters = Parameters()) {
        self.parameters = parameters
    }

    public func request(with baseURL: URL) throws -> URLRequest? {
        var components = URLComponents(url: baseURL, resolvingAgainstBaseURL: true)
        components?.path = path
        components?.queryItems = [
            URLQueryItem(name: "filter[platforms]", value: parameters.filter[.platforms]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "exists[parent]", value: parameters.exists[.parent].map { String(describing: $0) }),
            URLQueryItem(name: "fields[appCategories]", value: parameters.fields[.appCategories]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit[].map { String($0) }),
            URLQueryItem(name: "limit[subcategories]", value: parameters.limit[.subcategories].map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of AppCategories
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(AppCategoriesResponse.self, from: data)
        case 400, 401, 403, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var filter: Filter = Filter()

        public var exists: Exists = Exists()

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

        public struct Exists: Hashable, Sendable {
            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<Exists, T>) -> T {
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

        public struct FilterPlatforms: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var iOS: Self { Self(rawValue: "IOS") }
            public static var macOS: Self { Self(rawValue: "MAC_OS") }
            public static var tvOS: Self { Self(rawValue: "TV_OS") }
            public static var visionOS: Self { Self(rawValue: "VISION_OS") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppCategories: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var platforms: Self { Self(rawValue: "platforms") }
            public static var subcategories: Self { Self(rawValue: "subcategories") }
            public static var parent: Self { Self(rawValue: "parent") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var subcategories: Self { Self(rawValue: "subcategories") }
            public static var parent: Self { Self(rawValue: "parent") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == AppCategoriesGetCollection.Parameters.Filter {
    /// filter by attribute 'platforms'
    public static var platforms: RelationKey<AppCategoriesGetCollection.Parameters.Filter, [AppCategoriesGetCollection.Parameters.FilterPlatforms]?> {
        .init(Relation(key: "filter[platforms]"))
    }
}

extension RelationKey where Group == AppCategoriesGetCollection.Parameters.Exists {
    /// filter by existence or non-existence of related 'parent'
    public static var parent: RelationKey<AppCategoriesGetCollection.Parameters.Exists, Bool?> {
        .init(Relation(key: "exists[parent]"))
    }
}

extension RelationKey where Group == AppCategoriesGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type appCategories
    public static var appCategories: RelationKey<AppCategoriesGetCollection.Parameters.Fields, [AppCategoriesGetCollection.Parameters.FieldsAppCategories]?> {
        .init(Relation(key: "fields[appCategories]"))
    }
}

extension RelationKey where Group == AppCategoriesGetCollection.Parameters.LimitValue {
    /// maximum number of related subcategories returned (when they are included)
    public static var subcategories: RelationKey<AppCategoriesGetCollection.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[subcategories]"))
    }
}
