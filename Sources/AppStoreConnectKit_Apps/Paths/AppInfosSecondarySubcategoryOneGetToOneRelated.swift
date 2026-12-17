import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AppInfosSecondarySubcategoryOneGetToOneRelated: Endpoint {
    public typealias Response = AppCategoryResponse

    public var path: String {
        return "/v1/appInfos/\(id)/secondarySubcategoryOne"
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
            URLQueryItem(name: "fields[appCategories]", value: parameters.fields[.appCategories]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit[subcategories]", value: parameters.limit[.subcategories].map { String($0) }),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: Single AppCategory
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(AppCategoryResponse.self, from: data)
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

extension RelationKey where Group == AppInfosSecondarySubcategoryOneGetToOneRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appCategories
    public static var appCategories: RelationKey<AppInfosSecondarySubcategoryOneGetToOneRelated.Parameters.Fields, [AppInfosSecondarySubcategoryOneGetToOneRelated.Parameters.FieldsAppCategories]?> {
        .init(Relation(key: "fields[appCategories]"))
    }
}

extension RelationKey where Group == AppInfosSecondarySubcategoryOneGetToOneRelated.Parameters.Limit {
    /// maximum number of related subcategories returned (when they are included)
    public static var subcategories: RelationKey<AppInfosSecondarySubcategoryOneGetToOneRelated.Parameters.Limit, Int?> {
        .init(Relation(key: "limit[subcategories]"))
    }
}
