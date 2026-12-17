import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AppsAppTagsGetToManyRelated: Endpoint {
    public typealias Response = AppTagsResponse

    public var path: String {
        return "/v1/apps/\(id)/appTags"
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
            URLQueryItem(name: "filter[visibleInAppStore]", value: parameters.filter[.visibleInAppStore]?.joined(separator: ",")),
            URLQueryItem(name: "sort", value: parameters.sort?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appTags]", value: parameters.fields[.appTags]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[territories]", value: parameters.fields[.territories]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit[].map { String($0) }),
            URLQueryItem(name: "limit[territories]", value: parameters.limit[.territories].map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of AppTags
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(AppTagsResponse.self, from: data)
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

        /// comma-separated list of sort expressions; resources will be sorted as specified
        public var sort: [Sort]?

        /// comma-separated list of relationships to include
        public var include: [Include]?

        public init(
            sort: [Sort]? = nil,
            include: [Include]? = nil
        ) {
            self.sort = sort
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

        public struct Sort: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var nameDesc: Self { Self(rawValue: "-name") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppTags: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var visibleInAppStore: Self { Self(rawValue: "visibleInAppStore") }
            public static var territories: Self { Self(rawValue: "territories") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public enum FieldsTerritories: String, Hashable, Codable, Sendable {
            case currency
        }

        public enum Include: String, Hashable, Codable, Sendable {
            case territories
        }
    }
}

extension RelationKey where Group == AppsAppTagsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'visibleInAppStore'
    public static var visibleInAppStore: RelationKey<AppsAppTagsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[visibleInAppStore]"))
    }
}

extension RelationKey where Group == AppsAppTagsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appTags
    public static var appTags: RelationKey<AppsAppTagsGetToManyRelated.Parameters.Fields, [AppsAppTagsGetToManyRelated.Parameters.FieldsAppTags]?> {
        .init(Relation(key: "fields[appTags]"))
    }
}

extension RelationKey where Group == AppsAppTagsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type territories
    public static var territories: RelationKey<AppsAppTagsGetToManyRelated.Parameters.Fields, [AppsAppTagsGetToManyRelated.Parameters.FieldsTerritories]?> {
        .init(Relation(key: "fields[territories]"))
    }
}

extension RelationKey where Group == AppsAppTagsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related territories returned (when they are included)
    public static var territories: RelationKey<AppsAppTagsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[territories]"))
    }
}
