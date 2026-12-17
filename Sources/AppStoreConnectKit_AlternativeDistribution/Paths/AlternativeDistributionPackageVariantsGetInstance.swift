import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AlternativeDistributionPackageVariantsGetInstance: Endpoint {
    public typealias Response = AlternativeDistributionPackageVariantResponse

    public var path: String {
        return "/v1/alternativeDistributionPackageVariants/\(id)"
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
            URLQueryItem(name: "fields[alternativeDistributionPackageVariants]", value: parameters.fields[.alternativeDistributionPackageVariants]?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: Single AlternativeDistributionPackageVariant
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(AlternativeDistributionPackageVariantResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var fields: Fields = Fields()

        public init() {}

        public struct Fields: Hashable, Sendable {
            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<Fields, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
        }

        public struct FieldsAlternativeDistributionPackageVariants: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var url: Self { Self(rawValue: "url") }
            public static var urlExpirationDate: Self { Self(rawValue: "urlExpirationDate") }
            public static var alternativeDistributionKeyBlob: Self { Self(rawValue: "alternativeDistributionKeyBlob") }
            public static var fileChecksum: Self { Self(rawValue: "fileChecksum") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }
    }
}

extension RelationKey where Group == AlternativeDistributionPackageVariantsGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type alternativeDistributionPackageVariants
    public static var alternativeDistributionPackageVariants: RelationKey<AlternativeDistributionPackageVariantsGetInstance.Parameters.Fields, [AlternativeDistributionPackageVariantsGetInstance.Parameters.FieldsAlternativeDistributionPackageVariants]?> {
        .init(Relation(key: "fields[alternativeDistributionPackageVariants]"))
    }
}
