import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct CiBuildRunsActionsGetToManyRelated: Endpoint {
    public typealias Response = CiBuildActionsResponse

    public var path: String {
        return "/v1/ciBuildRuns/\(id)/actions"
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
            URLQueryItem(name: "fields[ciBuildActions]", value: parameters.fields[.ciBuildActions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[ciBuildRuns]", value: parameters.fields[.ciBuildRuns]?.map(\.rawValue).joined(separator: ",")),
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

    /// - 200: List of CiBuildActions
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(CiBuildActionsResponse.self, from: data)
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

        public struct FieldsCiBuildActions: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var actionType: Self { Self(rawValue: "actionType") }
            public static var startedDate: Self { Self(rawValue: "startedDate") }
            public static var finishedDate: Self { Self(rawValue: "finishedDate") }
            public static var issueCounts: Self { Self(rawValue: "issueCounts") }
            public static var executionProgress: Self { Self(rawValue: "executionProgress") }
            public static var completionStatus: Self { Self(rawValue: "completionStatus") }
            public static var isRequiredToPass: Self { Self(rawValue: "isRequiredToPass") }
            public static var buildRun: Self { Self(rawValue: "buildRun") }
            public static var artifacts: Self { Self(rawValue: "artifacts") }
            public static var issues: Self { Self(rawValue: "issues") }
            public static var testResults: Self { Self(rawValue: "testResults") }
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

        public enum Include: String, Hashable, Codable, Sendable {
            case buildRun
        }
    }
}

extension RelationKey where Group == CiBuildRunsActionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type ciBuildActions
    public static var ciBuildActions: RelationKey<CiBuildRunsActionsGetToManyRelated.Parameters.Fields, [CiBuildRunsActionsGetToManyRelated.Parameters.FieldsCiBuildActions]?> {
        .init(Relation(key: "fields[ciBuildActions]"))
    }
}

extension RelationKey where Group == CiBuildRunsActionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type ciBuildRuns
    public static var ciBuildRuns: RelationKey<CiBuildRunsActionsGetToManyRelated.Parameters.Fields, [CiBuildRunsActionsGetToManyRelated.Parameters.FieldsCiBuildRuns]?> {
        .init(Relation(key: "fields[ciBuildRuns]"))
    }
}
