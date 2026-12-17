import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKitRuntime
import AppStoreConnectKit_Core

public struct AppCustomProductPageLocalizationsGetInstance: Endpoint {
    public typealias Response = AppCustomProductPageLocalizationResponse

    public var path: String {
        return "/v1/appCustomProductPageLocalizations/\(id)"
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
            URLQueryItem(name: "fields[appCustomProductPageLocalizations]", value: parameters.fields[.appCustomProductPageLocalizations]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appCustomProductPageVersions]", value: parameters.fields[.appCustomProductPageVersions]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appScreenshotSets]", value: parameters.fields[.appScreenshotSets]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appPreviewSets]", value: parameters.fields[.appPreviewSets]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "fields[appAssetLibraryPlacements]", value: parameters.fields[.appAssetLibraryPlacements]?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "include", value: parameters.include?.map(\.rawValue).joined(separator: ",")),
            URLQueryItem(name: "limit[appPreviewSets]", value: parameters.limit[.appPreviewSets].map { String($0) }),
            URLQueryItem(name: "limit[appScreenshotSets]", value: parameters.limit[.appScreenshotSets].map { String($0) }),
            URLQueryItem(name: "limit[placements]", value: parameters.limit[.placements].map { String($0) }),
            URLQueryItem(name: "limit[searchKeywords]", value: parameters.limit[.searchKeywords].map { String($0) }),
        ].filter { $0.value != nil }
        if components?.queryItems?.isEmpty ?? false {
            components?.queryItems = nil
        }
        var urlRequest = components?.url.map { URLRequest(url: $0) }
        urlRequest?.httpMethod = "GET"
        return urlRequest
    }

    /// - 200: Single AppCustomProductPageLocalization
    /// - 400: Parameter error(s)
    /// - 401: Unauthorized error(s)
    /// - 403: Forbidden error
    /// - 404: Not found error
    /// - 429: Rate limit exceeded error
    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> Response {
        let decoder = JSONDecoder()
        switch urlResponse.statusCode {
        case 200:
            return try decoder.decode(AppCustomProductPageLocalizationResponse.self, from: data)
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

        public struct FieldsAppCustomProductPageVersions: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var version: Self { Self(rawValue: "version") }
            public static var state: Self { Self(rawValue: "state") }
            public static var deepLink: Self { Self(rawValue: "deepLink") }
            public static var appCustomProductPage: Self { Self(rawValue: "appCustomProductPage") }
            public static var appCustomProductPageLocalizations: Self { Self(rawValue: "appCustomProductPageLocalizations") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppScreenshotSets: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var screenshotDisplayType: Self { Self(rawValue: "screenshotDisplayType") }
            public static var appStoreVersionLocalization: Self { Self(rawValue: "appStoreVersionLocalization") }
            public static var appCustomProductPageLocalization: Self { Self(rawValue: "appCustomProductPageLocalization") }
            public static var appStoreVersionExperimentTreatmentLocalization: Self { Self(rawValue: "appStoreVersionExperimentTreatmentLocalization") }
            public static var appScreenshots: Self { Self(rawValue: "appScreenshots") }
            public var description: String { return rawValue }
            public var rawValue: String
            public init(rawValue: String) {
                self.rawValue = rawValue
            }
        }

        public struct FieldsAppPreviewSets: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
            public static var previewType: Self { Self(rawValue: "previewType") }
            public static var appStoreVersionLocalization: Self { Self(rawValue: "appStoreVersionLocalization") }
            public static var appCustomProductPageLocalization: Self { Self(rawValue: "appCustomProductPageLocalization") }
            public static var appStoreVersionExperimentTreatmentLocalization: Self { Self(rawValue: "appStoreVersionExperimentTreatmentLocalization") }
            public static var appPreviews: Self { Self(rawValue: "appPreviews") }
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

        public struct Include: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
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
    }
}

extension RelationKey where Group == AppCustomProductPageLocalizationsGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type appCustomProductPageLocalizations
    public static var appCustomProductPageLocalizations: RelationKey<AppCustomProductPageLocalizationsGetInstance.Parameters.Fields, [AppCustomProductPageLocalizationsGetInstance.Parameters.FieldsAppCustomProductPageLocalizations]?> {
        .init(Relation(key: "fields[appCustomProductPageLocalizations]"))
    }
}

extension RelationKey where Group == AppCustomProductPageLocalizationsGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type appCustomProductPageVersions
    public static var appCustomProductPageVersions: RelationKey<AppCustomProductPageLocalizationsGetInstance.Parameters.Fields, [AppCustomProductPageLocalizationsGetInstance.Parameters.FieldsAppCustomProductPageVersions]?> {
        .init(Relation(key: "fields[appCustomProductPageVersions]"))
    }
}

extension RelationKey where Group == AppCustomProductPageLocalizationsGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type appScreenshotSets
    public static var appScreenshotSets: RelationKey<AppCustomProductPageLocalizationsGetInstance.Parameters.Fields, [AppCustomProductPageLocalizationsGetInstance.Parameters.FieldsAppScreenshotSets]?> {
        .init(Relation(key: "fields[appScreenshotSets]"))
    }
}

extension RelationKey where Group == AppCustomProductPageLocalizationsGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type appPreviewSets
    public static var appPreviewSets: RelationKey<AppCustomProductPageLocalizationsGetInstance.Parameters.Fields, [AppCustomProductPageLocalizationsGetInstance.Parameters.FieldsAppPreviewSets]?> {
        .init(Relation(key: "fields[appPreviewSets]"))
    }
}

extension RelationKey where Group == AppCustomProductPageLocalizationsGetInstance.Parameters.Fields {
    /// the fields to include for returned resources of type appAssetLibraryPlacements
    public static var appAssetLibraryPlacements: RelationKey<AppCustomProductPageLocalizationsGetInstance.Parameters.Fields, [AppCustomProductPageLocalizationsGetInstance.Parameters.FieldsAppAssetLibraryPlacements]?> {
        .init(Relation(key: "fields[appAssetLibraryPlacements]"))
    }
}

extension RelationKey where Group == AppCustomProductPageLocalizationsGetInstance.Parameters.Limit {
    /// maximum number of related appPreviewSets returned (when they are included)
    public static var appPreviewSets: RelationKey<AppCustomProductPageLocalizationsGetInstance.Parameters.Limit, Int?> {
        .init(Relation(key: "limit[appPreviewSets]"))
    }
}

extension RelationKey where Group == AppCustomProductPageLocalizationsGetInstance.Parameters.Limit {
    /// maximum number of related appScreenshotSets returned (when they are included)
    public static var appScreenshotSets: RelationKey<AppCustomProductPageLocalizationsGetInstance.Parameters.Limit, Int?> {
        .init(Relation(key: "limit[appScreenshotSets]"))
    }
}

extension RelationKey where Group == AppCustomProductPageLocalizationsGetInstance.Parameters.Limit {
    /// maximum number of related placements returned (when they are included)
    public static var placements: RelationKey<AppCustomProductPageLocalizationsGetInstance.Parameters.Limit, Int?> {
        .init(Relation(key: "limit[placements]"))
    }
}

extension RelationKey where Group == AppCustomProductPageLocalizationsGetInstance.Parameters.Limit {
    /// maximum number of related searchKeywords returned (when they are included)
    public static var searchKeywords: RelationKey<AppCustomProductPageLocalizationsGetInstance.Parameters.Limit, Int?> {
        .init(Relation(key: "limit[searchKeywords]"))
    }
}
