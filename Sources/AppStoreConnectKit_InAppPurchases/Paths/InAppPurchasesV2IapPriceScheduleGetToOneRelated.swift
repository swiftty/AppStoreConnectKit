import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct InAppPurchasesV2IapPriceScheduleGetToOneRelated: Endpoint {
    public typealias Response = InAppPurchasePriceScheduleResponse

    public var path: String {
        return "/v2/inAppPurchases/\(id)/iapPriceSchedule"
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
            URLQueryItem(name: "fields[inAppPurchasePriceSchedules]", value: parameters.fields[.inAppPurchasePriceSchedules]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[territories]", value: parameters.fields[.territories]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[inAppPurchasePrices]", value: parameters.fields[.inAppPurchasePrices]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit[manualPrices]", value: parameters.limit[.manualPrices].map { String($0) }),
            URLQueryItem(name: "limit[automaticPrices]", value: parameters.limit[.automaticPrices].map { String($0) }),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: Single InAppPurchasePriceSchedule
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(InAppPurchasePriceScheduleResponse.self, from: data)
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

        public struct FieldsInAppPurchasePriceSchedules: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var baseTerritory: Self { Self(rawValue: "baseTerritory") }
            public static var manualPrices: Self { Self(rawValue: "manualPrices") }
            public static var automaticPrices: Self { Self(rawValue: "automaticPrices") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public enum FieldsTerritories: String, Hashable, Codable, Sendable {
            case currency
        }

        public struct FieldsInAppPurchasePrices: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var startDate: Self { Self(rawValue: "startDate") }
            public static var endDate: Self { Self(rawValue: "endDate") }
            public static var manual: Self { Self(rawValue: "manual") }
            public static var inAppPurchasePricePoint: Self { Self(rawValue: "inAppPurchasePricePoint") }
            public static var territory: Self { Self(rawValue: "territory") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var baseTerritory: Self { Self(rawValue: "baseTerritory") }
            public static var manualPrices: Self { Self(rawValue: "manualPrices") }
            public static var automaticPrices: Self { Self(rawValue: "automaticPrices") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == InAppPurchasesV2IapPriceScheduleGetToOneRelated.Parameters.Fields {
    /// the fields to include for returned resources of type inAppPurchasePriceSchedules
    public static var inAppPurchasePriceSchedules: RelationKey<InAppPurchasesV2IapPriceScheduleGetToOneRelated.Parameters.Fields, [InAppPurchasesV2IapPriceScheduleGetToOneRelated.Parameters.FieldsInAppPurchasePriceSchedules]?> {
        .init(Relation(key: "fields[inAppPurchasePriceSchedules]"))
    }
}

extension RelationKey where Group == InAppPurchasesV2IapPriceScheduleGetToOneRelated.Parameters.Fields {
    /// the fields to include for returned resources of type territories
    public static var territories: RelationKey<InAppPurchasesV2IapPriceScheduleGetToOneRelated.Parameters.Fields, [InAppPurchasesV2IapPriceScheduleGetToOneRelated.Parameters.FieldsTerritories]?> {
        .init(Relation(key: "fields[territories]"))
    }
}

extension RelationKey where Group == InAppPurchasesV2IapPriceScheduleGetToOneRelated.Parameters.Fields {
    /// the fields to include for returned resources of type inAppPurchasePrices
    public static var inAppPurchasePrices: RelationKey<InAppPurchasesV2IapPriceScheduleGetToOneRelated.Parameters.Fields, [InAppPurchasesV2IapPriceScheduleGetToOneRelated.Parameters.FieldsInAppPurchasePrices]?> {
        .init(Relation(key: "fields[inAppPurchasePrices]"))
    }
}

extension RelationKey where Group == InAppPurchasesV2IapPriceScheduleGetToOneRelated.Parameters.Limit {
    /// maximum number of related manualPrices returned (when they are included)
    public static var manualPrices: RelationKey<InAppPurchasesV2IapPriceScheduleGetToOneRelated.Parameters.Limit, Int?> {
        .init(Relation(key: "limit[manualPrices]"))
    }
}

extension RelationKey where Group == InAppPurchasesV2IapPriceScheduleGetToOneRelated.Parameters.Limit {
    /// maximum number of related automaticPrices returned (when they are included)
    public static var automaticPrices: RelationKey<InAppPurchasesV2IapPriceScheduleGetToOneRelated.Parameters.Limit, Int?> {
        .init(Relation(key: "limit[automaticPrices]"))
    }
}
