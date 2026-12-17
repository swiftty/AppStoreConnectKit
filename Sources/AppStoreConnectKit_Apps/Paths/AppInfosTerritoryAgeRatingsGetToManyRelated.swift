import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AppInfosTerritoryAgeRatingsGetToManyRelated: Endpoint {
    public typealias Response = TerritoryAgeRatingsResponse

    public var path: String {
        return "/v1/appInfos/\(id)/territoryAgeRatings"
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
            URLQueryItem(name: "fields[territoryAgeRatings]", value: parameters.fields[.territoryAgeRatings]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[territories]", value: parameters.fields[.territories]?.map(\.rawValue).joined(separator: ",")),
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

    /// - 200: List of TerritoryAgeRatings
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(TerritoryAgeRatingsResponse.self, from: data)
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

        public struct FieldsTerritoryAgeRatings: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var appStoreAgeRating: Self { Self(rawValue: "appStoreAgeRating") }
            public static var territory: Self { Self(rawValue: "territory") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public enum FieldsTerritories: String, Hashable, Codable, Sendable {
            case currency
        }

        public enum Include: String, Hashable, Codable, Sendable {
            case territory
        }
    }
}

extension RelationKey where Group == AppInfosTerritoryAgeRatingsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type territoryAgeRatings
    public static var territoryAgeRatings: RelationKey<AppInfosTerritoryAgeRatingsGetToManyRelated.Parameters.Fields, [AppInfosTerritoryAgeRatingsGetToManyRelated.Parameters.FieldsTerritoryAgeRatings]?> {
        .init(Relation(key: "fields[territoryAgeRatings]"))
    }
}

extension RelationKey where Group == AppInfosTerritoryAgeRatingsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type territories
    public static var territories: RelationKey<AppInfosTerritoryAgeRatingsGetToManyRelated.Parameters.Fields, [AppInfosTerritoryAgeRatingsGetToManyRelated.Parameters.FieldsTerritories]?> {
        .init(Relation(key: "fields[territories]"))
    }
}
