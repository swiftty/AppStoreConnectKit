import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct BetaTestersBetaGroupsGetToManyRelated: Endpoint {
    public typealias Response = BetaGroupsWithoutIncludesResponse

    public var path: String {
        return "/v1/betaTesters/\(id)/betaGroups"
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
            URLQueryItem(name: "fields[betaGroups]", value: parameters.fields[.betaGroups]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit.map { String($0) }),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of BetaGroups with get
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(BetaGroupsWithoutIncludesResponse.self, from: data)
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

        public struct FieldsBetaGroups: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var name: Self { Self(rawValue: "name") }
            public static var createdDate: Self { Self(rawValue: "createdDate") }
            public static var isInternalGroup: Self { Self(rawValue: "isInternalGroup") }
            public static var hasAccessToAllBuilds: Self { Self(rawValue: "hasAccessToAllBuilds") }
            public static var publicLinkEnabled: Self { Self(rawValue: "publicLinkEnabled") }
            public static var publicLinkId: Self { Self(rawValue: "publicLinkId") }
            public static var publicLinkLimitEnabled: Self { Self(rawValue: "publicLinkLimitEnabled") }
            public static var publicLinkLimit: Self { Self(rawValue: "publicLinkLimit") }
            public static var publicLink: Self { Self(rawValue: "publicLink") }
            public static var feedbackEnabled: Self { Self(rawValue: "feedbackEnabled") }
            public static var iosBuildsAvailableForAppleSiliconMac: Self { Self(rawValue: "iosBuildsAvailableForAppleSiliconMac") }
            public static var iosBuildsAvailableForAppleVision: Self { Self(rawValue: "iosBuildsAvailableForAppleVision") }
            public static var app: Self { Self(rawValue: "app") }
            public static var builds: Self { Self(rawValue: "builds") }
            public static var betaTesters: Self { Self(rawValue: "betaTesters") }
            public static var betaRecruitmentCriteria: Self { Self(rawValue: "betaRecruitmentCriteria") }
            public static var betaRecruitmentCriterionCompatibleBuildCheck: Self { Self(rawValue: "betaRecruitmentCriterionCompatibleBuildCheck") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == BetaTestersBetaGroupsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type betaGroups
    public static var betaGroups: RelationKey<BetaTestersBetaGroupsGetToManyRelated.Parameters.Fields, [BetaTestersBetaGroupsGetToManyRelated.Parameters.FieldsBetaGroups]?> {
        .init(Relation(key: "fields[betaGroups]"))
    }
}
