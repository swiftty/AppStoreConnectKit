import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AppsAppAvailabilityV2GetToOneRelated: Endpoint {
    public typealias Response = AppAvailabilityV2Response

    public var path: String {
        return "/v1/apps/\(id)/appAvailabilityV2"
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
            URLQueryItem(name: "fields[appAvailabilities]", value: parameters.fields[.appAvailabilities]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[territoryAvailabilities]", value: parameters.fields[.territoryAvailabilities]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit[territoryAvailabilities]", value: parameters.limit[.territoryAvailabilities].map { String($0) }),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: Single AppAvailability
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(AppAvailabilityV2Response.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var fields: Fields = Fields()

        public var limit: Limit = Limit()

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

        public struct Limit: Hashable, Sendable {
            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<Limit, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
        }

        public struct FieldsAppAvailabilities: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var availableInNewTerritories: Self { Self(rawValue: "availableInNewTerritories") }
            public static var territoryAvailabilities: Self { Self(rawValue: "territoryAvailabilities") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsTerritoryAvailabilities: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var available: Self { Self(rawValue: "available") }
            public static var releaseDate: Self { Self(rawValue: "releaseDate") }
            public static var preOrderEnabled: Self { Self(rawValue: "preOrderEnabled") }
            public static var preOrderPublishDate: Self { Self(rawValue: "preOrderPublishDate") }
            public static var contentStatuses: Self { Self(rawValue: "contentStatuses") }
            public static var territory: Self { Self(rawValue: "territory") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public enum Include: String, Hashable, Codable, Sendable {
            case territoryAvailabilities
        }
    }
}

extension RelationKey where Group == AppsAppAvailabilityV2GetToOneRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appAvailabilities
    public static var appAvailabilities: RelationKey<AppsAppAvailabilityV2GetToOneRelated.Parameters.Fields, [AppsAppAvailabilityV2GetToOneRelated.Parameters.FieldsAppAvailabilities]?> {
        .init(Relation(key: "fields[appAvailabilities]"))
    }
}

extension RelationKey where Group == AppsAppAvailabilityV2GetToOneRelated.Parameters.Fields {
    /// the fields to include for returned resources of type territoryAvailabilities
    public static var territoryAvailabilities: RelationKey<AppsAppAvailabilityV2GetToOneRelated.Parameters.Fields, [AppsAppAvailabilityV2GetToOneRelated.Parameters.FieldsTerritoryAvailabilities]?> {
        .init(Relation(key: "fields[territoryAvailabilities]"))
    }
}

extension RelationKey where Group == AppsAppAvailabilityV2GetToOneRelated.Parameters.Limit {
    /// maximum number of related territoryAvailabilities returned (when they are included)
    public static var territoryAvailabilities: RelationKey<AppsAppAvailabilityV2GetToOneRelated.Parameters.Limit, Int?> {
        .init(Relation(key: "limit[territoryAvailabilities]"))
    }
}
