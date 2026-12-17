import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AppAssetLibraryVideosGetInstance: Endpoint {
    public typealias Response = AppAssetLibraryVideoResponse

    public var path: String {
        return "/v1/appAssetLibraryVideos/\(id)"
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
            URLQueryItem(name: "fields[appAssetLibraryVideos]", value: parameters.fields[.appAssetLibraryVideos]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appAssetLibraryPlacements]", value: parameters.fields[.appAssetLibraryPlacements]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit[placements]", value: parameters.limit[.placements].map { String($0) }),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: Single AppAssetLibraryVideo
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(AppAssetLibraryVideoResponse.self, from: data)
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

        public struct FieldsAppAssetLibraryVideos: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var category: Self { Self(rawValue: "category") }
            public static var createdDate: Self { Self(rawValue: "createdDate") }
            public static var lastModifiedDate: Self { Self(rawValue: "lastModifiedDate") }
            public static var fileName: Self { Self(rawValue: "fileName") }
            public static var fileSize: Self { Self(rawValue: "fileSize") }
            public static var previewFrameImage: Self { Self(rawValue: "previewFrameImage") }
            public static var previewFrameTimeCode: Self { Self(rawValue: "previewFrameTimeCode") }
            public static var referenceName: Self { Self(rawValue: "referenceName") }
            public static var specId: Self { Self(rawValue: "specId") }
            public static var state: Self { Self(rawValue: "state") }
            public static var stateDetails: Self { Self(rawValue: "stateDetails") }
            public static var uploadOperations: Self { Self(rawValue: "uploadOperations") }
            public static var videoAsset: Self { Self(rawValue: "videoAsset") }
            public static var placements: Self { Self(rawValue: "placements") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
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

        public enum Include: String, Hashable, Codable, Sendable {
            case placements
        }
    }
}

extension RelationKey where Group == AppAssetLibraryVideosGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type appAssetLibraryVideos
    public static var appAssetLibraryVideos: RelationKey<AppAssetLibraryVideosGetInstance.Parameters.Fields, [AppAssetLibraryVideosGetInstance.Parameters.FieldsAppAssetLibraryVideos]?> {
        .init(Relation(key: "fields[appAssetLibraryVideos]"))
    }
}

extension RelationKey where Group == AppAssetLibraryVideosGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type appAssetLibraryPlacements
    public static var appAssetLibraryPlacements: RelationKey<AppAssetLibraryVideosGetInstance.Parameters.Fields, [AppAssetLibraryVideosGetInstance.Parameters.FieldsAppAssetLibraryPlacements]?> {
        .init(Relation(key: "fields[appAssetLibraryPlacements]"))
    }
}

extension RelationKey where Group == AppAssetLibraryVideosGetInstance.Parameters.Limit {
    /// maximum number of related placements returned (when they are included)
    public static var placements: RelationKey<AppAssetLibraryVideosGetInstance.Parameters.Limit, Int?> {
        .init(Relation(key: "limit[placements]"))
    }
}
