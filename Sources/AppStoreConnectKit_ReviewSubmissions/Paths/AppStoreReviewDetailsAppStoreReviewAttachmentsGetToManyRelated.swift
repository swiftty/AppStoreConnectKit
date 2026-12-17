import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AppStoreReviewDetailsAppStoreReviewAttachmentsGetToManyRelated: Endpoint {
    public typealias Response = AppStoreReviewAttachmentsResponse

    public var path: String {
        return "/v1/appStoreReviewDetails/\(id)/appStoreReviewAttachments"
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
            URLQueryItem(name: "fields[appStoreReviewAttachments]", value: parameters.fields[.appStoreReviewAttachments]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appStoreReviewDetails]", value: parameters.fields[.appStoreReviewDetails]?.map(\.rawValue).joined(separator: ",")),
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

    /// - 200: List of AppStoreReviewAttachments
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(AppStoreReviewAttachmentsResponse.self, from: data)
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

        public struct FieldsAppStoreReviewAttachments: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var fileSize: Self { Self(rawValue: "fileSize") }
            public static var fileName: Self { Self(rawValue: "fileName") }
            public static var sourceFileChecksum: Self { Self(rawValue: "sourceFileChecksum") }
            public static var uploadOperations: Self { Self(rawValue: "uploadOperations") }
            public static var assetDeliveryState: Self { Self(rawValue: "assetDeliveryState") }
            public static var appStoreReviewDetail: Self { Self(rawValue: "appStoreReviewDetail") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppStoreReviewDetails: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var contactFirstName: Self { Self(rawValue: "contactFirstName") }
            public static var contactLastName: Self { Self(rawValue: "contactLastName") }
            public static var contactPhone: Self { Self(rawValue: "contactPhone") }
            public static var contactEmail: Self { Self(rawValue: "contactEmail") }
            public static var demoAccountName: Self { Self(rawValue: "demoAccountName") }
            public static var demoAccountPassword: Self { Self(rawValue: "demoAccountPassword") }
            public static var demoAccountRequired: Self { Self(rawValue: "demoAccountRequired") }
            public static var notes: Self { Self(rawValue: "notes") }
            public static var appStoreVersion: Self { Self(rawValue: "appStoreVersion") }
            public static var appStoreReviewAttachments: Self { Self(rawValue: "appStoreReviewAttachments") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public enum Include: String, Hashable, Codable, Sendable {
            case appStoreReviewDetail
        }
    }
}

extension RelationKey where Group == AppStoreReviewDetailsAppStoreReviewAttachmentsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appStoreReviewAttachments
    public static var appStoreReviewAttachments: RelationKey<AppStoreReviewDetailsAppStoreReviewAttachmentsGetToManyRelated.Parameters.Fields, [AppStoreReviewDetailsAppStoreReviewAttachmentsGetToManyRelated.Parameters.FieldsAppStoreReviewAttachments]?> {
        .init(Relation(key: "fields[appStoreReviewAttachments]"))
    }
}

extension RelationKey where Group == AppStoreReviewDetailsAppStoreReviewAttachmentsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appStoreReviewDetails
    public static var appStoreReviewDetails: RelationKey<AppStoreReviewDetailsAppStoreReviewAttachmentsGetToManyRelated.Parameters.Fields, [AppStoreReviewDetailsAppStoreReviewAttachmentsGetToManyRelated.Parameters.FieldsAppStoreReviewDetails]?> {
        .init(Relation(key: "fields[appStoreReviewDetails]"))
    }
}
