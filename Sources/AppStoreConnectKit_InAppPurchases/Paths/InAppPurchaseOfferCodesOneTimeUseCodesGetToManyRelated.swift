import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct InAppPurchaseOfferCodesOneTimeUseCodesGetToManyRelated: Endpoint {
    public typealias Response = InAppPurchaseOfferCodeOneTimeUseCodesResponse

    public var path: String {
        return "/v1/inAppPurchaseOfferCodes/\(id)/oneTimeUseCodes"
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
            URLQueryItem(name: "fields[inAppPurchaseOfferCodeOneTimeUseCodes]", value: parameters.fields[.inAppPurchaseOfferCodeOneTimeUseCodes]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[actors]", value: parameters.fields[.actors]?.map(\.rawValue).joined(separator: ",")),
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

    /// - 200: List of InAppPurchaseOfferCodeOneTimeUseCodes
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(InAppPurchaseOfferCodeOneTimeUseCodesResponse.self, from: data)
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

        public struct FieldsInAppPurchaseOfferCodeOneTimeUseCodes: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var numberOfCodes: Self { Self(rawValue: "numberOfCodes") }
            public static var createdDate: Self { Self(rawValue: "createdDate") }
            public static var expirationDate: Self { Self(rawValue: "expirationDate") }
            public static var active: Self { Self(rawValue: "active") }
            public static var environment: Self { Self(rawValue: "environment") }
            public static var values: Self { Self(rawValue: "values") }
            public static var createdByActor: Self { Self(rawValue: "createdByActor") }
            public static var deactivatedByActor: Self { Self(rawValue: "deactivatedByActor") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsActors: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var actorType: Self { Self(rawValue: "actorType") }
            public static var userFirstName: Self { Self(rawValue: "userFirstName") }
            public static var userLastName: Self { Self(rawValue: "userLastName") }
            public static var userEmail: Self { Self(rawValue: "userEmail") }
            public static var apiKeyId: Self { Self(rawValue: "apiKeyId") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var createdByActor: Self { Self(rawValue: "createdByActor") }
            public static var deactivatedByActor: Self { Self(rawValue: "deactivatedByActor") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == InAppPurchaseOfferCodesOneTimeUseCodesGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type inAppPurchaseOfferCodeOneTimeUseCodes
    public static var inAppPurchaseOfferCodeOneTimeUseCodes: RelationKey<InAppPurchaseOfferCodesOneTimeUseCodesGetToManyRelated.Parameters.Fields, [InAppPurchaseOfferCodesOneTimeUseCodesGetToManyRelated.Parameters.FieldsInAppPurchaseOfferCodeOneTimeUseCodes]?> {
        .init(Relation(key: "fields[inAppPurchaseOfferCodeOneTimeUseCodes]"))
    }
}

extension RelationKey where Group == InAppPurchaseOfferCodesOneTimeUseCodesGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type actors
    public static var actors: RelationKey<InAppPurchaseOfferCodesOneTimeUseCodesGetToManyRelated.Parameters.Fields, [InAppPurchaseOfferCodesOneTimeUseCodesGetToManyRelated.Parameters.FieldsActors]?> {
        .init(Relation(key: "fields[actors]"))
    }
}
