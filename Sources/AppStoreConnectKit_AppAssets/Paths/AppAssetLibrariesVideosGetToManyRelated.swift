import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AppAssetLibrariesVideosGetToManyRelated: Endpoint {
    public typealias Response = AppAssetLibraryVideosResponse

    public var path: String {
        return "/v1/appAssetLibraries/\(id)/videos"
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
            URLQueryItem(name: "filter[category]", value: parameters.filter[.category]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[state]", value: parameters.filter[.state]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[referenceName]", value: parameters.filter[.referenceName]?.joined(separator: ",")),
            URLQueryItem(name: "filter[specId]", value: parameters.filter[.specId]?.joined(separator: ",")),
            URLQueryItem(name: "filter[id]", value: parameters.filter[.id]?.joined(separator: ",")),
            URLQueryItem(name: "sort", value: parameters.sort?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appAssetLibraryVideos]", value: parameters.fields[.appAssetLibraryVideos]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appAssetLibraryPlacements]", value: parameters.fields[.appAssetLibraryPlacements]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit", value: parameters.limit[].map { String($0) }),
            URLQueryItem(name: "limit[placements]", value: parameters.limit[.placements].map { String($0) }),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: List of AppAssetLibraryVideos
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(AppAssetLibraryVideosResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var filter: Filter = Filter()

        public var fields: Fields = Fields()

        public var limit: LimitValue = LimitValue()

        /// comma-separated list of sort expressions; resources will be sorted as specified
        public var sort: [Sort]?

        /// comma-separated list of relationships to include
        public var include: [Include]?

        public init(
            sort: [Sort]? = nil,
            include: [Include]? = nil
        ) {
            self.sort = sort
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

        public struct LimitValue: Hashable, Sendable {
            /// maximum resources per page
            public subscript() -> Int? {
                get { self[RelationKey<LimitValue, Int?>(Relation(key: "limit"))] }
                set { self[RelationKey<LimitValue, Int?>(Relation(key: "limit"))] = newValue }
            }

            public subscript<T: Hashable & Sendable>(_ relation: RelationKey<LimitValue, T>) -> T {
                get { values[relation.relation] }
                set { values[relation.relation] = newValue }
            }

            private var values = RelationValues()
        }

        public struct FilterCategory: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var creativeAssets: Self { Self(rawValue: "CREATIVE_ASSETS") }
            public static var appScreenshotsAndPreviews: Self { Self(rawValue: "APP_SCREENSHOTS_AND_PREVIEWS") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FilterState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var awaitingUpload: Self { Self(rawValue: "AWAITING_UPLOAD") }
            public static var uploadComplete: Self { Self(rawValue: "UPLOAD_COMPLETE") }
            public static var failed: Self { Self(rawValue: "FAILED") }
            public static var complete: Self { Self(rawValue: "COMPLETE") }
            public static var prepareForSubmission: Self { Self(rawValue: "PREPARE_FOR_SUBMISSION") }
            public static var readyForReview: Self { Self(rawValue: "READY_FOR_REVIEW") }
            public static var waitingForReview: Self { Self(rawValue: "WAITING_FOR_REVIEW") }
            public static var inReview: Self { Self(rawValue: "IN_REVIEW") }
            public static var accepted: Self { Self(rawValue: "ACCEPTED") }
            public static var approved: Self { Self(rawValue: "APPROVED") }
            public static var rejected: Self { Self(rawValue: "REJECTED") }
            public static var archived: Self { Self(rawValue: "ARCHIVED") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Sort: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var createdDate: Self { Self(rawValue: "createdDate") }
            public static var createdDateDesc: Self { Self(rawValue: "-createdDate") }
            public static var lastModifiedDate: Self { Self(rawValue: "lastModifiedDate") }
            public static var lastModifiedDateDesc: Self { Self(rawValue: "-lastModifiedDate") }
            public static var referenceName: Self { Self(rawValue: "referenceName") }
            public static var referenceNameDesc: Self { Self(rawValue: "-referenceName") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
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

extension RelationKey where Group == AppAssetLibrariesVideosGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'category'
    public static var category: RelationKey<AppAssetLibrariesVideosGetToManyRelated.Parameters.Filter, [AppAssetLibrariesVideosGetToManyRelated.Parameters.FilterCategory]?> {
        .init(Relation(key: "filter[category]"))
    }
}

extension RelationKey where Group == AppAssetLibrariesVideosGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'state'
    public static var state: RelationKey<AppAssetLibrariesVideosGetToManyRelated.Parameters.Filter, [AppAssetLibrariesVideosGetToManyRelated.Parameters.FilterState]?> {
        .init(Relation(key: "filter[state]"))
    }
}

extension RelationKey where Group == AppAssetLibrariesVideosGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'referenceName'
    public static var referenceName: RelationKey<AppAssetLibrariesVideosGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[referenceName]"))
    }
}

extension RelationKey where Group == AppAssetLibrariesVideosGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'specId'
    public static var specId: RelationKey<AppAssetLibrariesVideosGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[specId]"))
    }
}

extension RelationKey where Group == AppAssetLibrariesVideosGetToManyRelated.Parameters.Filter {
    /// filter by id(s)
    public static var id: RelationKey<AppAssetLibrariesVideosGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[id]"))
    }
}

extension RelationKey where Group == AppAssetLibrariesVideosGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appAssetLibraryVideos
    public static var appAssetLibraryVideos: RelationKey<AppAssetLibrariesVideosGetToManyRelated.Parameters.Fields, [AppAssetLibrariesVideosGetToManyRelated.Parameters.FieldsAppAssetLibraryVideos]?> {
        .init(Relation(key: "fields[appAssetLibraryVideos]"))
    }
}

extension RelationKey where Group == AppAssetLibrariesVideosGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appAssetLibraryPlacements
    public static var appAssetLibraryPlacements: RelationKey<AppAssetLibrariesVideosGetToManyRelated.Parameters.Fields, [AppAssetLibrariesVideosGetToManyRelated.Parameters.FieldsAppAssetLibraryPlacements]?> {
        .init(Relation(key: "fields[appAssetLibraryPlacements]"))
    }
}

extension RelationKey where Group == AppAssetLibrariesVideosGetToManyRelated.Parameters.LimitValue {
    /// maximum number of related placements returned (when they are included)
    public static var placements: RelationKey<AppAssetLibrariesVideosGetToManyRelated.Parameters.LimitValue, Int?> {
        .init(Relation(key: "limit[placements]"))
    }
}
