import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct ScmRepositoriesPullRequestsGetToManyRelated: Endpoint {
    public typealias Response = ScmPullRequestsResponse

    public var path: String {
        return "/v1/scmRepositories/\(id)/pullRequests"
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
            URLQueryItem(name: "fields[scmPullRequests]", value: parameters.fields[.scmPullRequests]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[scmRepositories]", value: parameters.fields[.scmRepositories]?.map(\.rawValue).joined(separator: ",")),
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

    /// - 200: List of ScmPullRequests
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(ScmPullRequestsResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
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

        public struct Fields: Hashable, Sendable {
            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<Fields, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
        }

        public struct FieldsScmPullRequests: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var title: Self { Self(rawValue: "title") }
            public static var number: Self { Self(rawValue: "number") }
            public static var webUrl: Self { Self(rawValue: "webUrl") }
            public static var sourceRepositoryOwner: Self { Self(rawValue: "sourceRepositoryOwner") }
            public static var sourceRepositoryName: Self { Self(rawValue: "sourceRepositoryName") }
            public static var sourceBranchName: Self { Self(rawValue: "sourceBranchName") }
            public static var destinationRepositoryOwner: Self { Self(rawValue: "destinationRepositoryOwner") }
            public static var destinationRepositoryName: Self { Self(rawValue: "destinationRepositoryName") }
            public static var destinationBranchName: Self { Self(rawValue: "destinationBranchName") }
            public static var isClosed: Self { Self(rawValue: "isClosed") }
            public static var isCrossRepository: Self { Self(rawValue: "isCrossRepository") }
            public static var repository: Self { Self(rawValue: "repository") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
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

        public enum Include: String, Hashable, Codable, Sendable {
            case repository
        }
    }
}

extension RelationKey where Group == ScmRepositoriesPullRequestsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type scmPullRequests
    public static var scmPullRequests: RelationKey<ScmRepositoriesPullRequestsGetToManyRelated.Parameters.Fields, [ScmRepositoriesPullRequestsGetToManyRelated.Parameters.FieldsScmPullRequests]?> {
        .init(Relation(key: "fields[scmPullRequests]"))
    }
}

extension RelationKey where Group == ScmRepositoriesPullRequestsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type scmRepositories
    public static var scmRepositories: RelationKey<ScmRepositoriesPullRequestsGetToManyRelated.Parameters.Fields, [ScmRepositoriesPullRequestsGetToManyRelated.Parameters.FieldsScmRepositories]?> {
        .init(Relation(key: "fields[scmRepositories]"))
    }
}
