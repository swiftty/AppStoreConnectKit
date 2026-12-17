import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct RetentionMessageVersionsPlacementGetToOneRelated: Endpoint {
    public typealias Response = AppAssetLibraryPlacementResponse

    public var path: String {
        return "/v1/retentionMessageVersions/\(id)/placement"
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
            URLQueryItem(name: "fields[appAssetLibraryPlacements]", value: parameters.fields[.appAssetLibraryPlacements]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appAssetLibraryImages]", value: parameters.fields[.appAssetLibraryImages]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appAssetLibraryVideos]", value: parameters.fields[.appAssetLibraryVideos]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appEventLocalizations]", value: parameters.fields[.appEventLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appStoreVersionLocalizations]", value: parameters.fields[.appStoreVersionLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appCustomProductPageLocalizations]", value: parameters.fields[.appCustomProductPageLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appStoreVersionExperimentTreatmentLocalizations]", value: parameters.fields[.appStoreVersionExperimentTreatmentLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[retentionMessageVersions]", value: parameters.fields[.retentionMessageVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: Single AppAssetLibraryPlacement
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(AppAssetLibraryPlacementResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var fields: Fields = Fields()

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

        public struct FieldsAppAssetLibraryImages: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var category: Self { Self(rawValue: "category") }
            public static var createdDate: Self { Self(rawValue: "createdDate") }
            public static var lastModifiedDate: Self { Self(rawValue: "lastModifiedDate") }
            public static var fileName: Self { Self(rawValue: "fileName") }
            public static var fileSize: Self { Self(rawValue: "fileSize") }
            public static var imageAsset: Self { Self(rawValue: "imageAsset") }
            public static var referenceName: Self { Self(rawValue: "referenceName") }
            public static var specId: Self { Self(rawValue: "specId") }
            public static var state: Self { Self(rawValue: "state") }
            public static var stateDetails: Self { Self(rawValue: "stateDetails") }
            public static var uploadOperations: Self { Self(rawValue: "uploadOperations") }
            public static var placements: Self { Self(rawValue: "placements") }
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

        public struct FieldsAppEventLocalizations: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var locale: Self { Self(rawValue: "locale") }
            public static var name: Self { Self(rawValue: "name") }
            public static var shortDescription: Self { Self(rawValue: "shortDescription") }
            public static var longDescription: Self { Self(rawValue: "longDescription") }
            public static var appEvent: Self { Self(rawValue: "appEvent") }
            public static var appEventScreenshots: Self { Self(rawValue: "appEventScreenshots") }
            public static var appEventVideoClips: Self { Self(rawValue: "appEventVideoClips") }
            public static var placements: Self { Self(rawValue: "placements") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppStoreVersionLocalizations: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var description: Self { Self(rawValue: "description") }
            public static var locale: Self { Self(rawValue: "locale") }
            public static var keywords: Self { Self(rawValue: "keywords") }
            public static var marketingUrl: Self { Self(rawValue: "marketingUrl") }
            public static var promotionalText: Self { Self(rawValue: "promotionalText") }
            public static var supportUrl: Self { Self(rawValue: "supportUrl") }
            public static var whatsNew: Self { Self(rawValue: "whatsNew") }
            public static var appStoreVersion: Self { Self(rawValue: "appStoreVersion") }
            public static var appScreenshotSets: Self { Self(rawValue: "appScreenshotSets") }
            public static var appPreviewSets: Self { Self(rawValue: "appPreviewSets") }
            public static var searchKeywords: Self { Self(rawValue: "searchKeywords") }
            public static var placements: Self { Self(rawValue: "placements") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppCustomProductPageLocalizations: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var locale: Self { Self(rawValue: "locale") }
            public static var promotionalText: Self { Self(rawValue: "promotionalText") }
            public static var appCustomProductPageVersion: Self { Self(rawValue: "appCustomProductPageVersion") }
            public static var appScreenshotSets: Self { Self(rawValue: "appScreenshotSets") }
            public static var appPreviewSets: Self { Self(rawValue: "appPreviewSets") }
            public static var searchKeywords: Self { Self(rawValue: "searchKeywords") }
            public static var placements: Self { Self(rawValue: "placements") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppStoreVersionExperimentTreatmentLocalizations: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var locale: Self { Self(rawValue: "locale") }
            public static var appStoreVersionExperimentTreatment: Self { Self(rawValue: "appStoreVersionExperimentTreatment") }
            public static var appScreenshotSets: Self { Self(rawValue: "appScreenshotSets") }
            public static var appPreviewSets: Self { Self(rawValue: "appPreviewSets") }
            public static var placements: Self { Self(rawValue: "placements") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsRetentionMessageVersions: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var state: Self { Self(rawValue: "state") }
            public static var retentionMessage: Self { Self(rawValue: "retentionMessage") }
            public static var localizations: Self { Self(rawValue: "localizations") }
            public static var placement: Self { Self(rawValue: "placement") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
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
    }
}

extension RelationKey where Group == RetentionMessageVersionsPlacementGetToOneRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appAssetLibraryPlacements
    public static var appAssetLibraryPlacements: RelationKey<RetentionMessageVersionsPlacementGetToOneRelated.Parameters.Fields, [RetentionMessageVersionsPlacementGetToOneRelated.Parameters.FieldsAppAssetLibraryPlacements]?> {
        .init(Relation(key: "fields[appAssetLibraryPlacements]"))
    }
}

extension RelationKey where Group == RetentionMessageVersionsPlacementGetToOneRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appAssetLibraryImages
    public static var appAssetLibraryImages: RelationKey<RetentionMessageVersionsPlacementGetToOneRelated.Parameters.Fields, [RetentionMessageVersionsPlacementGetToOneRelated.Parameters.FieldsAppAssetLibraryImages]?> {
        .init(Relation(key: "fields[appAssetLibraryImages]"))
    }
}

extension RelationKey where Group == RetentionMessageVersionsPlacementGetToOneRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appAssetLibraryVideos
    public static var appAssetLibraryVideos: RelationKey<RetentionMessageVersionsPlacementGetToOneRelated.Parameters.Fields, [RetentionMessageVersionsPlacementGetToOneRelated.Parameters.FieldsAppAssetLibraryVideos]?> {
        .init(Relation(key: "fields[appAssetLibraryVideos]"))
    }
}

extension RelationKey where Group == RetentionMessageVersionsPlacementGetToOneRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appEventLocalizations
    public static var appEventLocalizations: RelationKey<RetentionMessageVersionsPlacementGetToOneRelated.Parameters.Fields, [RetentionMessageVersionsPlacementGetToOneRelated.Parameters.FieldsAppEventLocalizations]?> {
        .init(Relation(key: "fields[appEventLocalizations]"))
    }
}

extension RelationKey where Group == RetentionMessageVersionsPlacementGetToOneRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appStoreVersionLocalizations
    public static var appStoreVersionLocalizations: RelationKey<RetentionMessageVersionsPlacementGetToOneRelated.Parameters.Fields, [RetentionMessageVersionsPlacementGetToOneRelated.Parameters.FieldsAppStoreVersionLocalizations]?> {
        .init(Relation(key: "fields[appStoreVersionLocalizations]"))
    }
}

extension RelationKey where Group == RetentionMessageVersionsPlacementGetToOneRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appCustomProductPageLocalizations
    public static var appCustomProductPageLocalizations: RelationKey<RetentionMessageVersionsPlacementGetToOneRelated.Parameters.Fields, [RetentionMessageVersionsPlacementGetToOneRelated.Parameters.FieldsAppCustomProductPageLocalizations]?> {
        .init(Relation(key: "fields[appCustomProductPageLocalizations]"))
    }
}

extension RelationKey where Group == RetentionMessageVersionsPlacementGetToOneRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appStoreVersionExperimentTreatmentLocalizations
    public static var appStoreVersionExperimentTreatmentLocalizations: RelationKey<RetentionMessageVersionsPlacementGetToOneRelated.Parameters.Fields, [RetentionMessageVersionsPlacementGetToOneRelated.Parameters.FieldsAppStoreVersionExperimentTreatmentLocalizations]?> {
        .init(Relation(key: "fields[appStoreVersionExperimentTreatmentLocalizations]"))
    }
}

extension RelationKey where Group == RetentionMessageVersionsPlacementGetToOneRelated.Parameters.Fields {
    /// the fields to include for returned resources of type retentionMessageVersions
    public static var retentionMessageVersions: RelationKey<RetentionMessageVersionsPlacementGetToOneRelated.Parameters.Fields, [RetentionMessageVersionsPlacementGetToOneRelated.Parameters.FieldsRetentionMessageVersions]?> {
        .init(Relation(key: "fields[retentionMessageVersions]"))
    }
}
