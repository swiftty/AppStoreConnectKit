import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct CiProductsAdditionalRepositoriesGetToManyRelated: Endpoint {
    public typealias Response = ScmRepositoriesResponse

    public var path: String {
        return "/v1/ciProducts/\(id)/additionalRepositories"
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
            URLQueryItem(name: "filter[id]", value: parameters.filter[.id]?.joined(separator: ",")),
            URLQueryItem(name: "fields[scmRepositories]", value: parameters.fields[.scmRepositories]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[scmProviders]", value: parameters.fields[.scmProviders]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[scmGitReferences]", value: parameters.fields[.scmGitReferences]?.map(\.rawValue).joined(separator: ",")),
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

    /// - 200: List of ScmRepositories
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(ScmRepositoriesResponse.self, from: data)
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

        public struct FieldsScmRepositories: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var lastAccessedDate: Self { Self(rawValue: "lastAccessedDate") }
            public static var httpCloneUrl: Self { Self(rawValue: "httpCloneUrl") }
            public static var sshCloneUrl: Self { Self(rawValue: "sshCloneUrl") }
            public static var ownerName: Self { Self(rawValue: "ownerName") }
            public static var repositoryName: Self { Self(rawValue: "repositoryName") }
            public static var scmProvider: Self { Self(rawValue: "scmProvider") }
            public static var defaultBranch: Self { Self(rawValue: "defaultBranch") }
            public static var gitReferences: Self { Self(rawValue: "gitReferences") }
            public static var pullRequests: Self { Self(rawValue: "pullRequests") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsScmProviders: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var scmProviderType: Self { Self(rawValue: "scmProviderType") }
            public static var url: Self { Self(rawValue: "url") }
            public static var repositories: Self { Self(rawValue: "repositories") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsScmGitReferences: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var canonicalName: Self { Self(rawValue: "canonicalName") }
            public static var isDeleted: Self { Self(rawValue: "isDeleted") }
            public static var kind: Self { Self(rawValue: "kind") }
            public static var repository: Self { Self(rawValue: "repository") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var scmProvider: Self { Self(rawValue: "scmProvider") }
            public static var defaultBranch: Self { Self(rawValue: "defaultBranch") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == CiProductsAdditionalRepositoriesGetToManyRelated.Parameters.Filter {
    /// filter by id(s)
    public static var id: RelationKey<CiProductsAdditionalRepositoriesGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[id]"))
    }
}

extension RelationKey where Group == CiProductsAdditionalRepositoriesGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type scmRepositories
    public static var scmRepositories: RelationKey<CiProductsAdditionalRepositoriesGetToManyRelated.Parameters.Fields, [CiProductsAdditionalRepositoriesGetToManyRelated.Parameters.FieldsScmRepositories]?> {
        .init(Relation(key: "fields[scmRepositories]"))
    }
}

extension RelationKey where Group == CiProductsAdditionalRepositoriesGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type scmProviders
    public static var scmProviders: RelationKey<CiProductsAdditionalRepositoriesGetToManyRelated.Parameters.Fields, [CiProductsAdditionalRepositoriesGetToManyRelated.Parameters.FieldsScmProviders]?> {
        .init(Relation(key: "fields[scmProviders]"))
    }
}

extension RelationKey where Group == CiProductsAdditionalRepositoriesGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type scmGitReferences
    public static var scmGitReferences: RelationKey<CiProductsAdditionalRepositoriesGetToManyRelated.Parameters.Fields, [CiProductsAdditionalRepositoriesGetToManyRelated.Parameters.FieldsScmGitReferences]?> {
        .init(Relation(key: "fields[scmGitReferences]"))
    }
}
