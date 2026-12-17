import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AppAssetLibraryPlacementOrderingRequestsCreateInstance: Endpoint {
    public typealias Response = AppAssetLibraryPlacementOrderingRequestResponse

    public var path: String {
        return "/v1/appAssetLibraryPlacementOrderingRequests"
    }

    public var parameters: Parameters

    public init(parameters: Parameters) {
        self.parameters = parameters
    }

    public func request(with baseURL: URL) throws -> URLRequest? {
        var components = URLComponents(url: baseURL, resolvingAgainstBaseURL: true)
        components?.path = path
        components?.queryItems = [
            URLQueryItem(name: "fields[appAssetLibraryPlacements]", value: parameters.fields[.appAssetLibraryPlacements]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appAssetLibraryPlacementOrderingRequests]", value: parameters.fields[.appAssetLibraryPlacementOrderingRequests]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit[orderedPlacements]", value: parameters.limit[.orderedPlacements].map { String($0) }),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "POST"
        urlRequest?.httpBody = try JSONEncoder().encode(parameters.body)
        urlRequest?.setValue("application/json", forHTTPHeaderField: "Content-Type")
        return urlRequest
    }

    /// - 201: Single AppAssetLibraryPlacementOrderingRequest
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 409: Request entity error(s)
    /// - 422: Unprocessable request entity error(s)
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 201:
            return try decoder.decode(AppAssetLibraryPlacementOrderingRequestResponse.self, from: data)
        case 400, 401, 403, 409, 422, 429:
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

        /// AppAssetLibraryPlacementOrderingRequest representation
        public var body: AppAssetLibraryPlacementOrderingRequestCreateRequest

        public init(
            include: [Include]? = nil,
            body: AppAssetLibraryPlacementOrderingRequestCreateRequest
        ) {
            self.include = include
            self.body = body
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

        public struct FieldsAppAssetLibraryPlacements: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var mediaType: Self { Self(rawValue: "mediaType") }
            public static var placementType: Self { Self(rawValue: "placementType") }
            public static var placementGroup: Self { Self(rawValue: "placementGroup") }
            public static var createdDate: Self { Self(rawValue: "createdDate") }
            public static var lastModifiedDate: Self { Self(rawValue: "lastModifiedDate") }
            public static var state: Self { Self(rawValue: "state") }
            public static var stateDetails: Self { Self(rawValue: "stateDetails") }
            public static var image: Self { Self(rawValue: "image") }
            public static var video: Self { Self(rawValue: "video") }
            public static var appEventLocalization: Self { Self(rawValue: "appEventLocalization") }
            public static var appStoreVersionLocalization: Self { Self(rawValue: "appStoreVersionLocalization") }
            public static var appCustomProductPageLocalization: Self { Self(rawValue: "appCustomProductPageLocalization") }
            public static var appStoreVersionExperimentTreatmentLocalization: Self { Self(rawValue: "appStoreVersionExperimentTreatmentLocalization") }
            public static var retentionMessageVersion: Self { Self(rawValue: "retentionMessageVersion") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public enum FieldsAppAssetLibraryPlacementOrderingRequests: String, Hashable, Codable, Sendable {
            case orderedPlacements
        }

        public enum Include: String, Hashable, Codable, Sendable {
            case orderedPlacements
        }
    }
}

extension RelationKey where Group == AppAssetLibraryPlacementOrderingRequestsCreateInstance.Parameters.Fields {
    /// the fields to include for returned resources of type appAssetLibraryPlacements
    public static var appAssetLibraryPlacements: RelationKey<AppAssetLibraryPlacementOrderingRequestsCreateInstance.Parameters.Fields, [AppAssetLibraryPlacementOrderingRequestsCreateInstance.Parameters.FieldsAppAssetLibraryPlacements]?> {
        .init(Relation(key: "fields[appAssetLibraryPlacements]"))
    }
}

extension RelationKey where Group == AppAssetLibraryPlacementOrderingRequestsCreateInstance.Parameters.Fields {
    /// the fields to include for returned resources of type appAssetLibraryPlacementOrderingRequests
    public static var appAssetLibraryPlacementOrderingRequests: RelationKey<AppAssetLibraryPlacementOrderingRequestsCreateInstance.Parameters.Fields, [AppAssetLibraryPlacementOrderingRequestsCreateInstance.Parameters.FieldsAppAssetLibraryPlacementOrderingRequests]?> {
        .init(Relation(key: "fields[appAssetLibraryPlacementOrderingRequests]"))
    }
}

extension RelationKey where Group == AppAssetLibraryPlacementOrderingRequestsCreateInstance.Parameters.Limit {
    /// maximum number of related orderedPlacements returned (when they are included)
    public static var orderedPlacements: RelationKey<AppAssetLibraryPlacementOrderingRequestsCreateInstance.Parameters.Limit, Int?> {
        .init(Relation(key: "limit[orderedPlacements]"))
    }
}
