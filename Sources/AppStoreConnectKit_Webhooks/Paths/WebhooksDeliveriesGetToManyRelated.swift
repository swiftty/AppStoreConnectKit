import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct WebhooksDeliveriesGetToManyRelated: Endpoint {
    public typealias Response = WebhookDeliveriesResponse

    public var path: String {
        return "/v1/webhooks/\(id)/deliveries"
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
            URLQueryItem(name: "filter[deliveryState]", value: parameters.filter[.deliveryState]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[createdDateGreaterThanOrEqualTo]", value: parameters.filter[.createdDateGreaterThanOrEqualTo]?.joined(separator: ",")),
            URLQueryItem(name: "filter[createdDateLessThan]", value: parameters.filter[.createdDateLessThan]?.joined(separator: ",")),
            URLQueryItem(name: "fields[webhookDeliveries]", value: parameters.fields[.webhookDeliveries]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[webhookEvents]", value: parameters.fields[.webhookEvents]?.map(\.rawValue).joined(separator: ",")),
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

    /// - 200: List of WebhookDeliveries
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(WebhookDeliveriesResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var filter: Filter = Filter()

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

        public struct FilterDeliveryState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var succeeded: Self { Self(rawValue: "SUCCEEDED") }
            public static var failed: Self { Self(rawValue: "FAILED") }
            public static var pending: Self { Self(rawValue: "PENDING") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsWebhookDeliveries: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var createdDate: Self { Self(rawValue: "createdDate") }
            public static var deliveryState: Self { Self(rawValue: "deliveryState") }
            public static var errorMessage: Self { Self(rawValue: "errorMessage") }
            public static var redelivery: Self { Self(rawValue: "redelivery") }
            public static var sentDate: Self { Self(rawValue: "sentDate") }
            public static var request: Self { Self(rawValue: "request") }
            public static var response: Self { Self(rawValue: "response") }
            public static var event: Self { Self(rawValue: "event") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsWebhookEvents: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var eventType: Self { Self(rawValue: "eventType") }
            public static var payload: Self { Self(rawValue: "payload") }
            public static var ping: Self { Self(rawValue: "ping") }
            public static var createdDate: Self { Self(rawValue: "createdDate") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public enum Include: String, Hashable, Codable, Sendable {
            case event
        }
    }
}

extension RelationKey where Group == WebhooksDeliveriesGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'deliveryState'
    public static var deliveryState: RelationKey<WebhooksDeliveriesGetToManyRelated.Parameters.Filter, [WebhooksDeliveriesGetToManyRelated.Parameters.FilterDeliveryState]?> {
        .init(Relation(key: "filter[deliveryState]"))
    }
}

extension RelationKey where Group == WebhooksDeliveriesGetToManyRelated.Parameters.Filter {
    /// filter by createdDateGreaterThanOrEqualTo
    public static var createdDateGreaterThanOrEqualTo: RelationKey<WebhooksDeliveriesGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[createdDateGreaterThanOrEqualTo]"))
    }
}

extension RelationKey where Group == WebhooksDeliveriesGetToManyRelated.Parameters.Filter {
    /// filter by createdDateLessThan
    public static var createdDateLessThan: RelationKey<WebhooksDeliveriesGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[createdDateLessThan]"))
    }
}

extension RelationKey where Group == WebhooksDeliveriesGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type webhookDeliveries
    public static var webhookDeliveries: RelationKey<WebhooksDeliveriesGetToManyRelated.Parameters.Fields, [WebhooksDeliveriesGetToManyRelated.Parameters.FieldsWebhookDeliveries]?> {
        .init(Relation(key: "fields[webhookDeliveries]"))
    }
}

extension RelationKey where Group == WebhooksDeliveriesGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type webhookEvents
    public static var webhookEvents: RelationKey<WebhooksDeliveriesGetToManyRelated.Parameters.Fields, [WebhooksDeliveriesGetToManyRelated.Parameters.FieldsWebhookEvents]?> {
        .init(Relation(key: "fields[webhookEvents]"))
    }
}
