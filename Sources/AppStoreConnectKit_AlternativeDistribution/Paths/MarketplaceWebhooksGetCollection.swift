import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct MarketplaceWebhooksGetCollection: Endpoint {
    public typealias Response = MarketplaceWebhooksResponse

    public var path: String {
        return "/v1/marketplaceWebhooks"
    }

    public var parameters: Parameters = Parameters()

    public init(parameters: Parameters = Parameters()) {
        self.parameters = parameters
    }

    public func request(with baseURL: URL) throws -> URLRequest? {
        var components = URLComponents(url: baseURL, resolvingAgainstBaseURL: true)
        components?.path = path
        components?.queryItems = [
            URLQueryItem(name: "fields[marketplaceWebhooks]", value: parameters.fields[.marketplaceWebhooks]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit.map { String($0) }),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of MarketplaceWebhooks
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(MarketplaceWebhooksResponse.self, from: data)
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

        public enum FieldsMarketplaceWebhooks: String, Hashable, Codable, Sendable {
            case endpointUrl
        }
    }
}

extension RelationKey where Group == MarketplaceWebhooksGetCollection.Parameters.Fields {
    /// the fields to include for returned resources of type marketplaceWebhooks
    public static var marketplaceWebhooks: RelationKey<MarketplaceWebhooksGetCollection.Parameters.Fields, [MarketplaceWebhooksGetCollection.Parameters.FieldsMarketplaceWebhooks]?> {
        .init(Relation(key: "fields[marketplaceWebhooks]"))
    }
}
