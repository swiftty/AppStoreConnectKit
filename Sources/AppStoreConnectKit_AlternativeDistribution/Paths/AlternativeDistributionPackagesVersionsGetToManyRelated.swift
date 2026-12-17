import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AlternativeDistributionPackagesVersionsGetToManyRelated: Endpoint {
    public typealias Response = AlternativeDistributionPackageVersionsResponse

    public var path: String {
        return "/v1/alternativeDistributionPackages/\(id)/versions"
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
            URLQueryItem(name: "fields[alternativeDistributionPackageVersions]", value: parameters.fields[.alternativeDistributionPackageVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[alternativeDistributionPackageVariants]", value: parameters.fields[.alternativeDistributionPackageVariants]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[alternativeDistributionPackageDeltas]", value: parameters.fields[.alternativeDistributionPackageDeltas]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[alternativeDistributionPackages]", value: parameters.fields[.alternativeDistributionPackages]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit[].map { String($0) }),
            URLQueryItem(name: "limit[variants]", value: parameters.limit[.variants].map { String($0) }),
            URLQueryItem(name: "limit[deltas]", value: parameters.limit[.deltas].map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of AlternativeDistributionPackageVersions
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(AlternativeDistributionPackageVersionsResponse.self, from: data)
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
            public static var completed: Self { Self(rawValue: "COMPLETED") }
            public static var replaced: Self { Self(rawValue: "REPLACED") }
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

        public struct FieldsAlternativeDistributionPackageVariants: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var url: Self { Self(rawValue: "url") }
            public static var urlExpirationDate: Self { Self(rawValue: "urlExpirationDate") }
            public static var alternativeDistributionKeyBlob: Self { Self(rawValue: "alternativeDistributionKeyBlob") }
            public static var fileChecksum: Self { Self(rawValue: "fileChecksum") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAlternativeDistributionPackageDeltas: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var url: Self { Self(rawValue: "url") }
            public static var urlExpirationDate: Self { Self(rawValue: "urlExpirationDate") }
            public static var alternativeDistributionKeyBlob: Self { Self(rawValue: "alternativeDistributionKeyBlob") }
            public static var fileChecksum: Self { Self(rawValue: "fileChecksum") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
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

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var variants: Self { Self(rawValue: "variants") }
            public static var deltas: Self { Self(rawValue: "deltas") }
            public static var alternativeDistributionPackage: Self { Self(rawValue: "alternativeDistributionPackage") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == AlternativeDistributionPackagesVersionsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'state'
    public static var state: RelationKey<AlternativeDistributionPackagesVersionsGetToManyRelated.Parameters.Filter, [AlternativeDistributionPackagesVersionsGetToManyRelated.Parameters.FilterState]?> {
        .init(Relation(key: "filter[state]"))
    }
}

extension RelationKey where Group == AlternativeDistributionPackagesVersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type alternativeDistributionPackageVersions
    public static var alternativeDistributionPackageVersions: RelationKey<AlternativeDistributionPackagesVersionsGetToManyRelated.Parameters.Fields, [AlternativeDistributionPackagesVersionsGetToManyRelated.Parameters.FieldsAlternativeDistributionPackageVersions]?> {
        .init(Relation(key: "fields[alternativeDistributionPackageVersions]"))
    }
}

extension RelationKey where Group == AlternativeDistributionPackagesVersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type alternativeDistributionPackageVariants
    public static var alternativeDistributionPackageVariants: RelationKey<AlternativeDistributionPackagesVersionsGetToManyRelated.Parameters.Fields, [AlternativeDistributionPackagesVersionsGetToManyRelated.Parameters.FieldsAlternativeDistributionPackageVariants]?> {
        .init(Relation(key: "fields[alternativeDistributionPackageVariants]"))
    }
}

extension RelationKey where Group == AlternativeDistributionPackagesVersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type alternativeDistributionPackageDeltas
    public static var alternativeDistributionPackageDeltas: RelationKey<AlternativeDistributionPackagesVersionsGetToManyRelated.Parameters.Fields, [AlternativeDistributionPackagesVersionsGetToManyRelated.Parameters.FieldsAlternativeDistributionPackageDeltas]?> {
        .init(Relation(key: "fields[alternativeDistributionPackageDeltas]"))
    }
}

extension RelationKey where Group == AlternativeDistributionPackagesVersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type alternativeDistributionPackages
    public static var alternativeDistributionPackages: RelationKey<AlternativeDistributionPackagesVersionsGetToManyRelated.Parameters.Fields, [AlternativeDistributionPackagesVersionsGetToManyRelated.Parameters.FieldsAlternativeDistributionPackages]?> {
        .init(Relation(key: "fields[alternativeDistributionPackages]"))
    }
}

extension RelationKey where Group == AlternativeDistributionPackagesVersionsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related variants returned (when they are included)
    public static var variants: RelationKey<AlternativeDistributionPackagesVersionsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[variants]"))
    }
}

extension RelationKey where Group == AlternativeDistributionPackagesVersionsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related deltas returned (when they are included)
    public static var deltas: RelationKey<AlternativeDistributionPackagesVersionsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[deltas]"))
    }
}
