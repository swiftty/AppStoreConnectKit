import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct SubscriptionPlanAvailabilitiesGetInstance: Endpoint {
    public typealias Response = SubscriptionPlanAvailabilityResponse

    public var path: String {
        return "/v1/subscriptionPlanAvailabilities/\(id)"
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
            URLQueryItem(name: "fields[subscriptionPlanAvailabilities]", value: parameters.fields[.subscriptionPlanAvailabilities]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[territories]", value: parameters.fields[.territories]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit[availableTerritories]", value: parameters.limit[.availableTerritories].map { String($0) }),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: Single SubscriptionPlanAvailability
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(SubscriptionPlanAvailabilityResponse.self, from: data)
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

        public struct FieldsSubscriptionPlanAvailabilities: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var availableInNewTerritories: Self { Self(rawValue: "availableInNewTerritories") }
            public static var planType: Self { Self(rawValue: "planType") }
            public static var availableTerritories: Self { Self(rawValue: "availableTerritories") }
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
            case availableTerritories
        }
    }
}

extension RelationKey where Group == SubscriptionPlanAvailabilitiesGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type subscriptionPlanAvailabilities
    public static var subscriptionPlanAvailabilities: RelationKey<SubscriptionPlanAvailabilitiesGetInstance.Parameters.Fields, [SubscriptionPlanAvailabilitiesGetInstance.Parameters.FieldsSubscriptionPlanAvailabilities]?> {
        .init(Relation(key: "fields[subscriptionPlanAvailabilities]"))
    }
}

extension RelationKey where Group == SubscriptionPlanAvailabilitiesGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type territories
    public static var territories: RelationKey<SubscriptionPlanAvailabilitiesGetInstance.Parameters.Fields, [SubscriptionPlanAvailabilitiesGetInstance.Parameters.FieldsTerritories]?> {
        .init(Relation(key: "fields[territories]"))
    }
}

extension RelationKey where Group == SubscriptionPlanAvailabilitiesGetInstance.Parameters.Limit {
    /// maximum number of related availableTerritories returned (when they are included)
    public static var availableTerritories: RelationKey<SubscriptionPlanAvailabilitiesGetInstance.Parameters.Limit, Int?> {
        .init(Relation(key: "limit[availableTerritories]"))
    }
}
