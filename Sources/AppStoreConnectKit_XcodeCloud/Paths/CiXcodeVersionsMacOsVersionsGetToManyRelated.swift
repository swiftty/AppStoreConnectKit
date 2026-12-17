import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct CiXcodeVersionsMacOsVersionsGetToManyRelated: Endpoint {
    public typealias Response = CiMacOsVersionsResponse

    public var path: String {
        return "/v1/ciXcodeVersions/\(id)/macOsVersions"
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
            URLQueryItem(name: "fields[ciMacOsVersions]", value: parameters.fields[.ciMacOsVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[ciXcodeVersions]", value: parameters.fields[.ciXcodeVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit[].map { String($0) }),
            URLQueryItem(name: "limit[xcodeVersions]", value: parameters.limit[.xcodeVersions].map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of CiMacOsVersions
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(CiMacOsVersionsResponse.self, from: data)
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

        public enum Include: String, Hashable, Codable, Sendable {
            case xcodeVersions
        }
    }
}

extension RelationKey where Group == CiXcodeVersionsMacOsVersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type ciMacOsVersions
    public static var ciMacOsVersions: RelationKey<CiXcodeVersionsMacOsVersionsGetToManyRelated.Parameters.Fields, [CiXcodeVersionsMacOsVersionsGetToManyRelated.Parameters.FieldsCiMacOsVersions]?> {
        .init(Relation(key: "fields[ciMacOsVersions]"))
    }
}

extension RelationKey where Group == CiXcodeVersionsMacOsVersionsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type ciXcodeVersions
    public static var ciXcodeVersions: RelationKey<CiXcodeVersionsMacOsVersionsGetToManyRelated.Parameters.Fields, [CiXcodeVersionsMacOsVersionsGetToManyRelated.Parameters.FieldsCiXcodeVersions]?> {
        .init(Relation(key: "fields[ciXcodeVersions]"))
    }
}

extension RelationKey where Group == CiXcodeVersionsMacOsVersionsGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related xcodeVersions returned (when they are included)
    public static var xcodeVersions: RelationKey<CiXcodeVersionsMacOsVersionsGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[xcodeVersions]"))
    }
}
