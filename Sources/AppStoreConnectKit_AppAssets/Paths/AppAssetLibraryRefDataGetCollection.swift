import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AppAssetLibraryRefDataGetCollection: Endpoint {
    public typealias Response = AppAssetLibraryRefDataResponse

    public var path: String {
        return "/v1/appAssetLibraryRefData"
    }

    public var parameters: Parameters = Parameters()

    public init(parameters: Parameters = Parameters()) {
        self.parameters = parameters
    }

    public func request(with baseURL: URL) throws -> URLRequest? {
        var components = URLComponents(url: baseURL, resolvingAgainstBaseURL: true)
        components?.path = path
        components?.queryItems = [
            URLQueryItem(name: "filter[placementTypes]", value: parameters.filter[.placementTypes]?.joined(separator: ",")),
            URLQueryItem(name: "filter[placementProfileGroups]", value: parameters.filter[.placementProfileGroups]?.joined(separator: ",")),
            URLQueryItem(name: "filter[features]", value: parameters.filter[.features]?.joined(separator: ",")),
            URLQueryItem(name: "filter[specs]", value: parameters.filter[.specs]?.joined(separator: ",")),
            URLQueryItem(name: "fields[appAssetLibraryRefData]", value: parameters.fields[.appAssetLibraryRefData]?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of AppAssetLibraryRefData
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(AppAssetLibraryRefDataResponse.self, from: data)
        case 400, 401, 403, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var filter: Filter = Filter()

        public var fields: Fields = Fields()

        public init() {}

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

        public struct FieldsAppAssetLibraryRefData: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var features: Self { Self(rawValue: "features") }
            public static var placementProfileGroups: Self { Self(rawValue: "placementProfileGroups") }
            public static var imageSpecs: Self { Self(rawValue: "imageSpecs") }
            public static var videoSpecs: Self { Self(rawValue: "videoSpecs") }
            public static var placementTypes: Self { Self(rawValue: "placementTypes") }
            public static var displayClasses: Self { Self(rawValue: "displayClasses") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == AppAssetLibraryRefDataGetCollection.Parameters.Filter {
    /// filter by attribute 'placementTypes'
    public static var placementTypes: RelationKey<AppAssetLibraryRefDataGetCollection.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[placementTypes]"))
    }
}

extension RelationKey where Group == AppAssetLibraryRefDataGetCollection.Parameters.Filter {
    /// filter by attribute 'placementProfileGroups'
    public static var placementProfileGroups: RelationKey<AppAssetLibraryRefDataGetCollection.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[placementProfileGroups]"))
    }
}

extension RelationKey where Group == AppAssetLibraryRefDataGetCollection.Parameters.Filter {
    /// filter by attribute 'features'
    public static var features: RelationKey<AppAssetLibraryRefDataGetCollection.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[features]"))
    }
}

extension RelationKey where Group == AppAssetLibraryRefDataGetCollection.Parameters.Filter {
    /// filter by specs
    public static var specs: RelationKey<AppAssetLibraryRefDataGetCollection.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[specs]"))
    }
}

extension RelationKey where Group == AppAssetLibraryRefDataGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type appAssetLibraryRefData
    public static var appAssetLibraryRefData: RelationKey<AppAssetLibraryRefDataGetCollection.Parameters.Fields, [AppAssetLibraryRefDataGetCollection.Parameters.FieldsAppAssetLibraryRefData]?> {
        .init(Relation(key: "fields[appAssetLibraryRefData]"))
    }
}
