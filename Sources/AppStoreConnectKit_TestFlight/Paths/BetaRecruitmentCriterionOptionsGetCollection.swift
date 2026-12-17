import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct BetaRecruitmentCriterionOptionsGetCollection: Endpoint {
    public typealias Response = BetaRecruitmentCriterionOptionsResponse

    public var path: String {
        return "/v1/betaRecruitmentCriterionOptions"
    }

    public var parameters: Parameters = Parameters()

    public init(parameters: Parameters = Parameters()) {
        self.parameters = parameters
    }

    public func request(with baseURL: URL) throws -> URLRequest? {
        var components = URLComponents(url: baseURL, resolvingAgainstBaseURL: true)
        components?.path = path
        components?.queryItems = [
            URLQueryItem(name: "fields[betaRecruitmentCriterionOptions]", value: parameters.fields[.betaRecruitmentCriterionOptions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit.map { String($0) }),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of BetaRecruitmentCriterionOptions
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(BetaRecruitmentCriterionOptionsResponse.self, from: data)
        case 400, 401, 403, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var fields: Fields = Fields()

        /// maximum resources per page
        public var limit: Int?

        public init(limit: Int? = nil) {
            self.limit = limit
        }

        public struct Fields: Hashable, Sendable {
            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<Fields, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
        }

        public enum FieldsBetaRecruitmentCriterionOptions: String, Hashable, Codable, Sendable {
            case deviceFamilyOsVersions
        }
    }
}

extension RelationKey where Group == BetaRecruitmentCriterionOptionsGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type betaRecruitmentCriterionOptions
    public static var betaRecruitmentCriterionOptions: RelationKey<BetaRecruitmentCriterionOptionsGetCollection.Parameters.Fields, [BetaRecruitmentCriterionOptionsGetCollection.Parameters.FieldsBetaRecruitmentCriterionOptions]?> {
        .init(Relation(key: "fields[betaRecruitmentCriterionOptions]"))
    }
}
