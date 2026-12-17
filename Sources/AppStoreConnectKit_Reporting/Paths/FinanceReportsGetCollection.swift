import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct FinanceReportsGetCollection: Endpoint {
    public typealias Response = Data

    public var path: String {
        return "/v1/financeReports"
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
            URLQueryItem(name: "filter[regionCode]", value: parameters.filter[.regionCode].joined(separator: ",")),
            URLQueryItem(name: "filter[reportDate]", value: parameters.filter[.reportDate].joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of FinanceReports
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
            public static var financial: Self { Self(rawValue: "FINANCIAL") }
            public static var financeDetail: Self { Self(rawValue: "FINANCE_DETAIL") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == FinanceReportsGetCollection.Parameters.Filter {
    /// filter by attribute 'vendorNumber'
    public static var vendorNumber: RelationKey<FinanceReportsGetCollection.Parameters.Filter, [String]> {
        .init(Relation(key: "filter[vendorNumber]"))
    }
}

extension RelationKey where Group == FinanceReportsGetCollection.Parameters.Filter {
    /// filter by attribute 'reportType'
    public static var reportType: RelationKey<FinanceReportsGetCollection.Parameters.Filter, [FinanceReportsGetCollection.Parameters.FilterReportType]> {
        .init(Relation(key: "filter[reportType]"))
    }
}

extension RelationKey where Group == FinanceReportsGetCollection.Parameters.Filter {
    /// filter by attribute 'regionCode'
    public static var regionCode: RelationKey<FinanceReportsGetCollection.Parameters.Filter, [String]> {
        .init(Relation(key: "filter[regionCode]"))
    }
}

extension RelationKey where Group == FinanceReportsGetCollection.Parameters.Filter {
    /// filter by attribute 'reportDate'
    public static var reportDate: RelationKey<FinanceReportsGetCollection.Parameters.Filter, [String]> {
        .init(Relation(key: "filter[reportDate]"))
    }
}
