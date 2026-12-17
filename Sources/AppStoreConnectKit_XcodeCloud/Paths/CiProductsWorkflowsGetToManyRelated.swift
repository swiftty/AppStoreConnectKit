import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct CiProductsWorkflowsGetToManyRelated: Endpoint {
    public typealias Response = CiWorkflowsResponse

    public var path: String {
        return "/v1/ciProducts/\(id)/workflows"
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
            URLQueryItem(name: "fields[ciWorkflows]", value: parameters.fields[.ciWorkflows]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[ciProducts]", value: parameters.fields[.ciProducts]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[scmRepositories]", value: parameters.fields[.scmRepositories]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[ciXcodeVersions]", value: parameters.fields[.ciXcodeVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[ciMacOsVersions]", value: parameters.fields[.ciMacOsVersions]?.map(\.rawValue).joined(separator: ",")),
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

    /// - 200: List of CiWorkflows
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(CiWorkflowsResponse.self, from: data)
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

        public struct FieldsCiWorkflows: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var description: Self { Self(rawValue: "description") }
            public static var branchStartCondition: Self { Self(rawValue: "branchStartCondition") }
            public static var tagStartCondition: Self { Self(rawValue: "tagStartCondition") }
            public static var pullRequestStartCondition: Self { Self(rawValue: "pullRequestStartCondition") }
            public static var scheduledStartCondition: Self { Self(rawValue: "scheduledStartCondition") }
            public static var manualBranchStartCondition: Self { Self(rawValue: "manualBranchStartCondition") }
            public static var manualTagStartCondition: Self { Self(rawValue: "manualTagStartCondition") }
            public static var manualPullRequestStartCondition: Self { Self(rawValue: "manualPullRequestStartCondition") }
            public static var actions: Self { Self(rawValue: "actions") }
            public static var isEnabled: Self { Self(rawValue: "isEnabled") }
            public static var isLockedForEditing: Self { Self(rawValue: "isLockedForEditing") }
            public static var clean: Self { Self(rawValue: "clean") }
            public static var containerFilePath: Self { Self(rawValue: "containerFilePath") }
            public static var lastModifiedDate: Self { Self(rawValue: "lastModifiedDate") }
            public static var product: Self { Self(rawValue: "product") }
            public static var repository: Self { Self(rawValue: "repository") }
            public static var xcodeVersion: Self { Self(rawValue: "xcodeVersion") }
            public static var macOsVersion: Self { Self(rawValue: "macOsVersion") }
            public static var buildRuns: Self { Self(rawValue: "buildRuns") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsCiProducts: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var createdDate: Self { Self(rawValue: "createdDate") }
            public static var productType: Self { Self(rawValue: "productType") }
            public static var app: Self { Self(rawValue: "app") }
            public static var bundleId: Self { Self(rawValue: "bundleId") }
            public static var workflows: Self { Self(rawValue: "workflows") }
            public static var primaryRepositories: Self { Self(rawValue: "primaryRepositories") }
            public static var additionalRepositories: Self { Self(rawValue: "additionalRepositories") }
            public static var buildRuns: Self { Self(rawValue: "buildRuns") }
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

        public struct FieldsCiXcodeVersions: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var version: Self { Self(rawValue: "version") }
            public static var name: Self { Self(rawValue: "name") }
            public static var testDestinations: Self { Self(rawValue: "testDestinations") }
            public static var macOsVersions: Self { Self(rawValue: "macOsVersions") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsCiMacOsVersions: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var version: Self { Self(rawValue: "version") }
            public static var name: Self { Self(rawValue: "name") }
            public static var xcodeVersions: Self { Self(rawValue: "xcodeVersions") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var product: Self { Self(rawValue: "product") }
            public static var repository: Self { Self(rawValue: "repository") }
            public static var xcodeVersion: Self { Self(rawValue: "xcodeVersion") }
            public static var macOsVersion: Self { Self(rawValue: "macOsVersion") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == CiProductsWorkflowsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type ciWorkflows
    public static var ciWorkflows: RelationKey<CiProductsWorkflowsGetToManyRelated.Parameters.Fields, [CiProductsWorkflowsGetToManyRelated.Parameters.FieldsCiWorkflows]?> {
        .init(Relation(key: "fields[ciWorkflows]"))
    }
}

extension RelationKey where Group == CiProductsWorkflowsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type ciProducts
    public static var ciProducts: RelationKey<CiProductsWorkflowsGetToManyRelated.Parameters.Fields, [CiProductsWorkflowsGetToManyRelated.Parameters.FieldsCiProducts]?> {
        .init(Relation(key: "fields[ciProducts]"))
    }
}

extension RelationKey where Group == CiProductsWorkflowsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type scmRepositories
    public static var scmRepositories: RelationKey<CiProductsWorkflowsGetToManyRelated.Parameters.Fields, [CiProductsWorkflowsGetToManyRelated.Parameters.FieldsScmRepositories]?> {
        .init(Relation(key: "fields[scmRepositories]"))
    }
}

extension RelationKey where Group == CiProductsWorkflowsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type ciXcodeVersions
    public static var ciXcodeVersions: RelationKey<CiProductsWorkflowsGetToManyRelated.Parameters.Fields, [CiProductsWorkflowsGetToManyRelated.Parameters.FieldsCiXcodeVersions]?> {
        .init(Relation(key: "fields[ciXcodeVersions]"))
    }
}

extension RelationKey where Group == CiProductsWorkflowsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type ciMacOsVersions
    public static var ciMacOsVersions: RelationKey<CiProductsWorkflowsGetToManyRelated.Parameters.Fields, [CiProductsWorkflowsGetToManyRelated.Parameters.FieldsCiMacOsVersions]?> {
        .init(Relation(key: "fields[ciMacOsVersions]"))
    }
}
