import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct BetaFeedbackCrashSubmissionsCrashLogGetToOneRelated: Endpoint {
    public typealias Response = BetaCrashLogResponse

    public var path: String {
        return "/v1/betaFeedbackCrashSubmissions/\(id)/crashLog"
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
            URLQueryItem(name: "fields[betaCrashLogs]", value: parameters.fields[.betaCrashLogs]?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: Single BetaCrashLog
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(BetaCrashLogResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var fields: Fields = Fields()

        public init() {}

        public struct Fields: Hashable, Sendable {
            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<Fields, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
        }

        public enum FieldsBetaCrashLogs: String, Hashable, Codable, Sendable {
            case logText
        }
    }
}

extension RelationKey where Group == BetaFeedbackCrashSubmissionsCrashLogGetToOneRelated.Parameters.Fields {
    /// the fields to include for returned resources of type betaCrashLogs
    public static var betaCrashLogs: RelationKey<BetaFeedbackCrashSubmissionsCrashLogGetToOneRelated.Parameters.Fields, [BetaFeedbackCrashSubmissionsCrashLogGetToOneRelated.Parameters.FieldsBetaCrashLogs]?> {
        .init(Relation(key: "fields[betaCrashLogs]"))
    }
}
