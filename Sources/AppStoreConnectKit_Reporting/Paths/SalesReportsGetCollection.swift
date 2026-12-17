import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct SalesReportsGetCollection: Endpoint {
    public typealias Response = Data

    public var path: String {
        return "/v1/salesReports"
    }

    public var parameters: Parameters

    public init(parameters: Parameters) {
        self.parameters = parameters
    }

    public func request(with baseURL: URL) throws -> URLRequest? {
        var components = URLComponents(url: baseURL, resolvingAgainstBaseURL: true)
        components?.path = path
        components?.queryItems = [
            URLQueryItem(name: "filter[vendorNumber]", value: parameters.filter[.vendorNumber].joined(separator: ",")),
            URLQueryItem(name: "filter[reportType]", value: parameters.filter[.reportType].map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[reportSubType]", value: parameters.filter[.reportSubType].map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[frequency]", value: parameters.filter[.frequency].map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[reportDate]", value: parameters.filter[.reportDate]?.joined(separator: ",")),
            URLQueryItem(name: "filter[version]", value: parameters.filter[.version]?.joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of SalesReports
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return data
        case 400, 401, 403, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var filter: Filter = Filter()

        public init() {}

        public struct Filter: Hashable, Sendable {
            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<Filter, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
        }

        public struct FilterReportType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var sales: Self { Self(rawValue: "SALES") }
            public static var preOrder: Self { Self(rawValue: "PRE_ORDER") }
            public static var newsstand: Self { Self(rawValue: "NEWSSTAND") }
            public static var subscription: Self { Self(rawValue: "SUBSCRIPTION") }
            public static var subscriptionEvent: Self { Self(rawValue: "SUBSCRIPTION_EVENT") }
            public static var subscriber: Self { Self(rawValue: "SUBSCRIBER") }
            public static var subscriptionOfferCodeRedemption: Self { Self(rawValue: "SUBSCRIPTION_OFFER_CODE_REDEMPTION") }
            public static var installs: Self { Self(rawValue: "INSTALLS") }
            public static var firstAnnual: Self { Self(rawValue: "FIRST_ANNUAL") }
            public static var winBackEligibility: Self { Self(rawValue: "WIN_BACK_ELIGIBILITY") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FilterReportSubType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var summary: Self { Self(rawValue: "SUMMARY") }
            public static var detailed: Self { Self(rawValue: "DETAILED") }
            public static var summaryInstallType: Self { Self(rawValue: "SUMMARY_INSTALL_TYPE") }
            public static var summaryTerritory: Self { Self(rawValue: "SUMMARY_TERRITORY") }
            public static var summaryChannel: Self { Self(rawValue: "SUMMARY_CHANNEL") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FilterFrequency: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var daily: Self { Self(rawValue: "DAILY") }
            public static var weekly: Self { Self(rawValue: "WEEKLY") }
            public static var monthly: Self { Self(rawValue: "MONTHLY") }
            public static var yearly: Self { Self(rawValue: "YEARLY") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == SalesReportsGetCollection.Parameters.Filter {
    /// filter by attribute 'vendorNumber'
    public static var vendorNumber: RelationKey<SalesReportsGetCollection.Parameters.Filter, [String]> {
        .init(Relation(key: "filter[vendorNumber]"))
    }
}

extension RelationKey where Group == SalesReportsGetCollection.Parameters.Filter {
    /// filter by attribute 'reportType'
    public static var reportType: RelationKey<SalesReportsGetCollection.Parameters.Filter, [SalesReportsGetCollection.Parameters.FilterReportType]> {
        .init(Relation(key: "filter[reportType]"))
    }
}

extension RelationKey where Group == SalesReportsGetCollection.Parameters.Filter {
    /// filter by attribute 'reportSubType'
    public static var reportSubType: RelationKey<SalesReportsGetCollection.Parameters.Filter, [SalesReportsGetCollection.Parameters.FilterReportSubType]> {
        .init(Relation(key: "filter[reportSubType]"))
    }
}

extension RelationKey where Group == SalesReportsGetCollection.Parameters.Filter {
    /// filter by attribute 'frequency'
    public static var frequency: RelationKey<SalesReportsGetCollection.Parameters.Filter, [SalesReportsGetCollection.Parameters.FilterFrequency]> {
        .init(Relation(key: "filter[frequency]"))
    }
}

extension RelationKey where Group == SalesReportsGetCollection.Parameters.Filter {
    /// filter by attribute 'reportDate'
    public static var reportDate: RelationKey<SalesReportsGetCollection.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[reportDate]"))
    }
}

extension RelationKey where Group == SalesReportsGetCollection.Parameters.Filter {
    /// filter by attribute 'version'
    public static var version: RelationKey<SalesReportsGetCollection.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[version]"))
    }
}
