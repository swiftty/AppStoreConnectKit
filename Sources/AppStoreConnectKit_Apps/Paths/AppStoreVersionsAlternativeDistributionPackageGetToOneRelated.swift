import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AppStoreVersionsAlternativeDistributionPackageGetToOneRelated: Endpoint {
    public typealias Response = AlternativeDistributionPackageResponse

    public var path: String {
        return "/v1/appStoreVersions/\(id)/alternativeDistributionPackage"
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
            URLQueryItem(name: "fields[alternativeDistributionPackages]", value: parameters.fields[.alternativeDistributionPackages]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[alternativeDistributionPackageVersions]", value: parameters.fields[.alternativeDistributionPackageVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit[versions]", value: parameters.limit[.versions].map { String($0) }),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: Single AlternativeDistributionPackage
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(AlternativeDistributionPackageResponse.self, from: data)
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

        public struct FieldsAlternativeDistributionPackages: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var sourceFileChecksum: Self { Self(rawValue: "sourceFileChecksum") }
            public static var versions: Self { Self(rawValue: "versions") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAlternativeDistributionPackageVersions: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var url: Self { Self(rawValue: "url") }
            public static var urlExpirationDate: Self { Self(rawValue: "urlExpirationDate") }
            public static var version: Self { Self(rawValue: "version") }
            public static var fileChecksum: Self { Self(rawValue: "fileChecksum") }
            public static var state: Self { Self(rawValue: "state") }
            public static var variants: Self { Self(rawValue: "variants") }
            public static var deltas: Self { Self(rawValue: "deltas") }
            public static var alternativeDistributionPackage: Self { Self(rawValue: "alternativeDistributionPackage") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public enum Include: String, Hashable, Codable, Sendable {
            case versions
        }
    }
}

extension RelationKey where Group == AppStoreVersionsAlternativeDistributionPackageGetToOneRelated.Parameters.Fields {
    /// the fields to include for returned resources of type alternativeDistributionPackages
    public static var alternativeDistributionPackages: RelationKey<AppStoreVersionsAlternativeDistributionPackageGetToOneRelated.Parameters.Fields, [AppStoreVersionsAlternativeDistributionPackageGetToOneRelated.Parameters.FieldsAlternativeDistributionPackages]?> {
        .init(Relation(key: "fields[alternativeDistributionPackages]"))
    }
}

extension RelationKey where Group == AppStoreVersionsAlternativeDistributionPackageGetToOneRelated.Parameters.Fields {
    /// the fields to include for returned resources of type alternativeDistributionPackageVersions
    public static var alternativeDistributionPackageVersions: RelationKey<AppStoreVersionsAlternativeDistributionPackageGetToOneRelated.Parameters.Fields, [AppStoreVersionsAlternativeDistributionPackageGetToOneRelated.Parameters.FieldsAlternativeDistributionPackageVersions]?> {
        .init(Relation(key: "fields[alternativeDistributionPackageVersions]"))
    }
}

extension RelationKey where Group == AppStoreVersionsAlternativeDistributionPackageGetToOneRelated.Parameters.Limit {
    /// maximum number of related versions returned (when they are included)
    public static var versions: RelationKey<AppStoreVersionsAlternativeDistributionPackageGetToOneRelated.Parameters.Limit, Int?> {
        .init(Relation(key: "limit[versions]"))
    }
}
