import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated: Endpoint {
    public typealias Response = AppAssetLibraryPlacementsResponse

    public var path: String {
        return "/v1/appStoreVersionExperimentTreatmentLocalizations/\(id)/placements"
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
            URLQueryItem(name: "filter[placementType]", value: parameters.filter[.placementType]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[placementGroup]", value: parameters.filter[.placementGroup]?.joined(separator: ",")),
            URLQueryItem(name: "filter[state]", value: parameters.filter[.state]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "filter[image]", value: parameters.filter[.image]?.joined(separator: ",")),
            URLQueryItem(name: "filter[video]", value: parameters.filter[.video]?.joined(separator: ",")),
            URLQueryItem(name: "filter[appEventLocalization]", value: parameters.filter[.appEventLocalization]?.joined(separator: ",")),
            URLQueryItem(name: "filter[appStoreVersionLocalization]", value: parameters.filter[.appStoreVersionLocalization]?.joined(separator: ",")),
            URLQueryItem(name: "filter[appCustomProductPageLocalization]", value: parameters.filter[.appCustomProductPageLocalization]?.joined(separator: ",")),
            URLQueryItem(name: "filter[id]", value: parameters.filter[.id]?.joined(separator: ",")),
            URLQueryItem(name: "sort", value: parameters.sort?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appAssetLibraryPlacements]", value: parameters.fields[.appAssetLibraryPlacements]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appAssetLibraryImages]", value: parameters.fields[.appAssetLibraryImages]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appAssetLibraryVideos]", value: parameters.fields[.appAssetLibraryVideos]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appEventLocalizations]", value: parameters.fields[.appEventLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appStoreVersionLocalizations]", value: parameters.fields[.appStoreVersionLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appCustomProductPageLocalizations]", value: parameters.fields[.appCustomProductPageLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appStoreVersionExperimentTreatmentLocalizations]", value: parameters.fields[.appStoreVersionExperimentTreatmentLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[retentionMessageVersions]", value: parameters.fields[.retentionMessageVersions]?.map(\.rawValue).joined(separator: ",")),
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

    /// - 200: List of AppAssetLibraryPlacements
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(AppAssetLibraryPlacementsResponse.self, from: data)
        case 400, 401, 403, 404, 429:
            throw try decoder.decode(ErrorResponse.self, from: data)
        default:
            throw try decoder.decode(ErrorResponse.self, from: data)
        }
    }

    public struct Parameters: Hashable, Sendable {
        public var filter: Filter = Filter()

        public var fields: Fields = Fields()

        /// comma-separated list of sort expressions; resources will be sorted as specified
        public var sort: [Sort]?

        /// maximum resources per page
        public var limit: Int?

        /// comma-separated list of relationships to include
        public var include: [Include]?

        public init(
            sort: [Sort]? = nil,
            limit: Int? = nil,
            include: [Include]? = nil
        ) {
            self.sort = sort
            self.limit = limit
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

        public struct FilterPlacementType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var appScreenshot: Self { Self(rawValue: "APP_SCREENSHOT") }
            public static var imessageAppScreenshot: Self { Self(rawValue: "IMESSAGE_APP_SCREENSHOT") }
            public static var appPreview: Self { Self(rawValue: "APP_PREVIEW") }
            public static var productPageHeaderAsset: Self { Self(rawValue: "PRODUCT_PAGE_HEADER_ASSET") }
            public static var appStoreSearchResultsAsset: Self { Self(rawValue: "APP_STORE_SEARCH_RESULTS_ASSET") }
            public static var searchResultsAdsAsset: Self { Self(rawValue: "SEARCH_RESULTS_ADS_ASSET") }
            public static var todayTabAdsAsset: Self { Self(rawValue: "TODAY_TAB_ADS_ASSET") }
            public static var eventCardAsset: Self { Self(rawValue: "EVENT_CARD_ASSET") }
            public static var eventDetailsPageAsset: Self { Self(rawValue: "EVENT_DETAILS_PAGE_ASSET") }
            public static var retentionMessageAsset: Self { Self(rawValue: "RETENTION_MESSAGE_ASSET") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FilterState: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var assetProcessing: Self { Self(rawValue: "ASSET_PROCESSING") }
            public static var failed: Self { Self(rawValue: "FAILED") }
            public static var parentPrepareForSubmission: Self { Self(rawValue: "PARENT_PREPARE_FOR_SUBMISSION") }
            public static var parentReadyForReview: Self { Self(rawValue: "PARENT_READY_FOR_REVIEW") }
            public static var parentWaitingForReview: Self { Self(rawValue: "PARENT_WAITING_FOR_REVIEW") }
            public static var parentInReview: Self { Self(rawValue: "PARENT_IN_REVIEW") }
            public static var parentApproved: Self { Self(rawValue: "PARENT_APPROVED") }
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
            public static var placementGroupPosition: Self { Self(rawValue: "placementGroupPosition") }
            public static var placementGroupPositionDesc: Self { Self(rawValue: "-placementGroupPosition") }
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

extension RelationKey where Group == AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'placementType'
    public static var placementType: RelationKey<AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.Filter, [AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.FilterPlacementType]?> {
        .init(Relation(key: "filter[placementType]"))
    }
}

extension RelationKey where Group == AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'placementGroup'
    public static var placementGroup: RelationKey<AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[placementGroup]"))
    }
}

extension RelationKey where Group == AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.Filter {
    /// filter by attribute 'state'
    public static var state: RelationKey<AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.Filter, [AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.FilterState]?> {
        .init(Relation(key: "filter[state]"))
    }
}

extension RelationKey where Group == AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.Filter {
    /// filter by id(s) of related 'image'
    public static var image: RelationKey<AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[image]"))
    }
}

extension RelationKey where Group == AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.Filter {
    /// filter by id(s) of related 'video'
    public static var video: RelationKey<AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[video]"))
    }
}

extension RelationKey where Group == AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.Filter {
    /// filter by id(s) of related 'appEventLocalization'
    public static var appEventLocalization: RelationKey<AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[appEventLocalization]"))
    }
}

extension RelationKey where Group == AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.Filter {
    /// filter by id(s) of related 'appStoreVersionLocalization'
    public static var appStoreVersionLocalization: RelationKey<AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[appStoreVersionLocalization]"))
    }
}

extension RelationKey where Group == AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.Filter {
    /// filter by id(s) of related 'appCustomProductPageLocalization'
    public static var appCustomProductPageLocalization: RelationKey<AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[appCustomProductPageLocalization]"))
    }
}

extension RelationKey where Group == AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.Filter {
    /// filter by id(s)
    public static var id: RelationKey<AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.Filter, [String]?> {
        .init(Relation(key: "filter[id]"))
    }
}

extension RelationKey where Group == AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appAssetLibraryPlacements
    public static var appAssetLibraryPlacements: RelationKey<AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.Fields, [AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.FieldsAppAssetLibraryPlacements]?> {
        .init(Relation(key: "fields[appAssetLibraryPlacements]"))
    }
}

extension RelationKey where Group == AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appAssetLibraryImages
    public static var appAssetLibraryImages: RelationKey<AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.Fields, [AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.FieldsAppAssetLibraryImages]?> {
        .init(Relation(key: "fields[appAssetLibraryImages]"))
    }
}

extension RelationKey where Group == AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appAssetLibraryVideos
    public static var appAssetLibraryVideos: RelationKey<AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.Fields, [AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.FieldsAppAssetLibraryVideos]?> {
        .init(Relation(key: "fields[appAssetLibraryVideos]"))
    }
}

extension RelationKey where Group == AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appEventLocalizations
    public static var appEventLocalizations: RelationKey<AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.Fields, [AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.FieldsAppEventLocalizations]?> {
        .init(Relation(key: "fields[appEventLocalizations]"))
    }
}

extension RelationKey where Group == AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appStoreVersionLocalizations
    public static var appStoreVersionLocalizations: RelationKey<AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.Fields, [AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.FieldsAppStoreVersionLocalizations]?> {
        .init(Relation(key: "fields[appStoreVersionLocalizations]"))
    }
}

extension RelationKey where Group == AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appCustomProductPageLocalizations
    public static var appCustomProductPageLocalizations: RelationKey<AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.Fields, [AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.FieldsAppCustomProductPageLocalizations]?> {
        .init(Relation(key: "fields[appCustomProductPageLocalizations]"))
    }
}

extension RelationKey where Group == AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type appStoreVersionExperimentTreatmentLocalizations
    public static var appStoreVersionExperimentTreatmentLocalizations: RelationKey<AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.Fields, [AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.FieldsAppStoreVersionExperimentTreatmentLocalizations]?> {
        .init(Relation(key: "fields[appStoreVersionExperimentTreatmentLocalizations]"))
    }
}

extension RelationKey where Group == AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.Fields {
    /// the fields to include for returned resources of type retentionMessageVersions
    public static var retentionMessageVersions: RelationKey<AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.Fields, [AppStoreVersionExperimentTreatmentLocalizationsPlacementsGetToManyRelated.Parameters.FieldsRetentionMessageVersions]?> {
        .init(Relation(key: "fields[retentionMessageVersions]"))
    }
}
