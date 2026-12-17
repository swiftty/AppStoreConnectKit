import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct BuildBundlesBetaAppClipInvocationsGetToManyRelated: Endpoint {
    public typealias Response = BetaAppClipInvocationsResponse

    public var path: String {
        return "/v1/buildBundles/\(id)/betaAppClipInvocations"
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
            URLQueryItem(name: "fields[betaAppClipInvocations]", value: parameters.fields[.betaAppClipInvocations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[betaAppClipInvocationLocalizations]", value: parameters.fields[.betaAppClipInvocationLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit[].map { String($0) }),
            URLQueryItem(name: "limit[betaAppClipInvocationLocalizations]", value: parameters.limit[.betaAppClipInvocationLocalizations].map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of BetaAppClipInvocations
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(BetaAppClipInvocationsResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var fields: Fields = Fields()

        public var limit: LimitValue = LimitValue()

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

        public struct FieldsBetaAppClipInvocations: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var url: Self { Self(rawValue: "url") }
            public static var betaAppClipInvocationLocalizations: Self { Self(rawValue: "betaAppClipInvocationLocalizations") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsBetaAppClipInvocationLocalizations: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var title: Self { Self(rawValue: "title") }
            public static var locale: Self { Self(rawValue: "locale") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public enum Include: String, Hashable, Codable, Sendable {
            case betaAppClipInvocationLocalizations
        }
    }
}

extension RelationKey where Group == BuildBundlesBetaAppClipInvocationsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type betaAppClipInvocations
    public static var betaAppClipInvocations: RelationKey<BuildBundlesBetaAppClipInvocationsGetToManyRelated.Parameters.Fields, [BuildBundlesBetaAppClipInvocationsGetToManyRelated.Parameters.FieldsBetaAppClipInvocations]?> {
        .init(Relation(key: "fields[betaAppClipInvocations]"))
    }
}

extension RelationKey where Group == BuildBundlesBetaAppClipInvocationsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type betaAppClipInvocationLocalizations
    public static var betaAppClipInvocationLocalizations: RelationKey<BuildBundlesBetaAppClipInvocationsGetToManyRelated.Parameters.Fields, [BuildBundlesBetaAppClipInvocationsGetToManyRelated.Parameters.FieldsBetaAppClipInvocationLocalizations]?> {
        .init(Relation(key: "fields[betaAppClipInvocationLocalizations]"))
    }
}

extension RelationKey where Group == BuildBundlesBetaAppClipInvocationsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related betaAppClipInvocationLocalizations returned (when they are included)
    public static var betaAppClipInvocationLocalizations: RelationKey<BuildBundlesBetaAppClipInvocationsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[betaAppClipInvocationLocalizations]"))
    }
}
