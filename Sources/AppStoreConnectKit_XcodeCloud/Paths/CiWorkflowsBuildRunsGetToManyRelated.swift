import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct CiWorkflowsBuildRunsGetToManyRelated: Endpoint {
    public typealias Response = CiBuildRunsResponse

    public var path: String {
        return "/v1/ciWorkflows/\(id)/buildRuns"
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
            URLQueryItem(name: "filter[builds]", value: parameters.filter[.builds]?.joined(separator: ",")),
            URLQueryItem(name: "sort", value: parameters.sort?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[ciBuildRuns]", value: parameters.fields[.ciBuildRuns]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[builds]", value: parameters.fields[.builds]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[ciWorkflows]", value: parameters.fields[.ciWorkflows]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[ciProducts]", value: parameters.fields[.ciProducts]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[scmGitReferences]", value: parameters.fields[.scmGitReferences]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[scmPullRequests]", value: parameters.fields[.scmPullRequests]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit[].map { String($0) }),
            URLQueryItem(name: "limit[builds]", value: parameters.limit[.builds].map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of CiBuildRuns
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(CiBuildRunsResponse.self, from: data)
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
            public static var number: Self { Self(rawValue: "number") }
            public static var numberDesc: Self { Self(rawValue: "-number") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsCiBuildRuns: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var number: Self { Self(rawValue: "number") }
            public static var createdDate: Self { Self(rawValue: "createdDate") }
            public static var startedDate: Self { Self(rawValue: "startedDate") }
            public static var finishedDate: Self { Self(rawValue: "finishedDate") }
            public static var sourceCommit: Self { Self(rawValue: "sourceCommit") }
            public static var destinationCommit: Self { Self(rawValue: "destinationCommit") }
            public static var isPullRequestBuild: Self { Self(rawValue: "isPullRequestBuild") }
            public static var issueCounts: Self { Self(rawValue: "issueCounts") }
            public static var executionProgress: Self { Self(rawValue: "executionProgress") }
            public static var completionStatus: Self { Self(rawValue: "completionStatus") }
            public static var startReason: Self { Self(rawValue: "startReason") }
            public static var cancelReason: Self { Self(rawValue: "cancelReason") }
            public static var builds: Self { Self(rawValue: "builds") }
            public static var workflow: Self { Self(rawValue: "workflow") }
            public static var product: Self { Self(rawValue: "product") }
            public static var sourceBranchOrTag: Self { Self(rawValue: "sourceBranchOrTag") }
            public static var destinationBranch: Self { Self(rawValue: "destinationBranch") }
            public static var actions: Self { Self(rawValue: "actions") }
            public static var pullRequest: Self { Self(rawValue: "pullRequest") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsBuilds: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var version: Self { Self(rawValue: "version") }
            public static var uploadedDate: Self { Self(rawValue: "uploadedDate") }
            public static var expirationDate: Self { Self(rawValue: "expirationDate") }
            public static var expired: Self { Self(rawValue: "expired") }
            public static var minOsVersion: Self { Self(rawValue: "minOsVersion") }
            public static var lsMinimumSystemVersion: Self { Self(rawValue: "lsMinimumSystemVersion") }
            public static var computedMinMacOsVersion: Self { Self(rawValue: "computedMinMacOsVersion") }
            public static var computedMinVisionOsVersion: Self { Self(rawValue: "computedMinVisionOsVersion") }
            public static var iconAssetToken: Self { Self(rawValue: "iconAssetToken") }
            public static var processingState: Self { Self(rawValue: "processingState") }
            public static var buildAudienceType: Self { Self(rawValue: "buildAudienceType") }
            public static var usesNonExemptEncryption: Self { Self(rawValue: "usesNonExemptEncryption") }
            public static var preReleaseVersion: Self { Self(rawValue: "preReleaseVersion") }
            public static var individualTesters: Self { Self(rawValue: "individualTesters") }
            public static var betaGroups: Self { Self(rawValue: "betaGroups") }
            public static var betaBuildLocalizations: Self { Self(rawValue: "betaBuildLocalizations") }
            public static var appEncryptionDeclaration: Self { Self(rawValue: "appEncryptionDeclaration") }
            public static var betaAppReviewSubmission: Self { Self(rawValue: "betaAppReviewSubmission") }
            public static var app: Self { Self(rawValue: "app") }
            public static var buildBetaDetail: Self { Self(rawValue: "buildBetaDetail") }
            public static var appStoreVersion: Self { Self(rawValue: "appStoreVersion") }
            public static var icons: Self { Self(rawValue: "icons") }
            public static var buildBundles: Self { Self(rawValue: "buildBundles") }
            public static var buildUpload: Self { Self(rawValue: "buildUpload") }
            public static var perfPowerMetrics: Self { Self(rawValue: "perfPowerMetrics") }
            public static var diagnosticSignatures: Self { Self(rawValue: "diagnosticSignatures") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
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

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var builds: Self { Self(rawValue: "builds") }
            public static var workflow: Self { Self(rawValue: "workflow") }
            public static var product: Self { Self(rawValue: "product") }
            public static var sourceBranchOrTag: Self { Self(rawValue: "sourceBranchOrTag") }
            public static var destinationBranch: Self { Self(rawValue: "destinationBranch") }
            public static var pullRequest: Self { Self(rawValue: "pullRequest") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == CiWorkflowsBuildRunsGetToManyRelated.Parameters.Filter {
    /// filter by id(s) of related 'builds'
    public static var builds: RelationKey<CiWorkflowsBuildRunsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[builds]"))
    }
}

extension RelationKey where Group == CiWorkflowsBuildRunsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type ciBuildRuns
    public static var ciBuildRuns: RelationKey<CiWorkflowsBuildRunsGetToManyRelated.Parameters.Fields, [CiWorkflowsBuildRunsGetToManyRelated.Parameters.FieldsCiBuildRuns]?> {
        .init(Relation(key: "fields[ciBuildRuns]"))
    }
}

extension RelationKey where Group == CiWorkflowsBuildRunsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type builds
    public static var builds: RelationKey<CiWorkflowsBuildRunsGetToManyRelated.Parameters.Fields, [CiWorkflowsBuildRunsGetToManyRelated.Parameters.FieldsBuilds]?> {
        .init(Relation(key: "fields[builds]"))
    }
}

extension RelationKey where Group == CiWorkflowsBuildRunsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type ciWorkflows
    public static var ciWorkflows: RelationKey<CiWorkflowsBuildRunsGetToManyRelated.Parameters.Fields, [CiWorkflowsBuildRunsGetToManyRelated.Parameters.FieldsCiWorkflows]?> {
        .init(Relation(key: "fields[ciWorkflows]"))
    }
}

extension RelationKey where Group == CiWorkflowsBuildRunsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type ciProducts
    public static var ciProducts: RelationKey<CiWorkflowsBuildRunsGetToManyRelated.Parameters.Fields, [CiWorkflowsBuildRunsGetToManyRelated.Parameters.FieldsCiProducts]?> {
        .init(Relation(key: "fields[ciProducts]"))
    }
}

extension RelationKey where Group == CiWorkflowsBuildRunsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type scmGitReferences
    public static var scmGitReferences: RelationKey<CiWorkflowsBuildRunsGetToManyRelated.Parameters.Fields, [CiWorkflowsBuildRunsGetToManyRelated.Parameters.FieldsScmGitReferences]?> {
        .init(Relation(key: "fields[scmGitReferences]"))
    }
}

extension RelationKey where Group == CiWorkflowsBuildRunsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type scmPullRequests
    public static var scmPullRequests: RelationKey<CiWorkflowsBuildRunsGetToManyRelated.Parameters.Fields, [CiWorkflowsBuildRunsGetToManyRelated.Parameters.FieldsScmPullRequests]?> {
        .init(Relation(key: "fields[scmPullRequests]"))
    }
}

extension RelationKey where Group == CiWorkflowsBuildRunsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related builds returned (when they are included)
    public static var builds: RelationKey<CiWorkflowsBuildRunsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[builds]"))
    }
}
