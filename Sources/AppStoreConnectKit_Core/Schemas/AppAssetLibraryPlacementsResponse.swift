import Foundation

public struct AppAssetLibraryPlacementsResponse: Hashable, Codable, Sendable {
    public var data: [AppAssetLibraryPlacement]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [AppAssetLibraryPlacement],
        included: [Included]? = nil,
        links: PagedDocumentLinks,
        meta: PagingInformation? = nil
    ) {
        self.data = data
        self.included = included
        self.links = links
        self.meta = meta
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case included
        case links
        case meta
    }
}

extension AppAssetLibraryPlacementsResponse {
    public enum Included: Hashable, Codable, Sendable {
        case appAssetLibraryImage(AppAssetLibraryImage)

        case appAssetLibraryVideo(AppAssetLibraryVideo)

        case appCustomProductPageLocalization(AppCustomProductPageLocalization)

        case appEventLocalization(AppEventLocalization)

        case appStoreVersionExperimentTreatmentLocalization(AppStoreVersionExperimentTreatmentLocalization)

        case appStoreVersionLocalization(AppStoreVersionLocalization)

        case retentionMessageVersion(RetentionMessageVersion)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .appAssetLibraryImage(try AppAssetLibraryImage(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appAssetLibraryVideo(try AppAssetLibraryVideo(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appCustomProductPageLocalization(try AppCustomProductPageLocalization(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appEventLocalization(try AppEventLocalization(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appStoreVersionExperimentTreatmentLocalization(try AppStoreVersionExperimentTreatmentLocalization(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appStoreVersionLocalization(try AppStoreVersionLocalization(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .retentionMessageVersion(try RetentionMessageVersion(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .appAssetLibraryImage(let value):
                try value.encode(to: encoder)
            case .appAssetLibraryVideo(let value):
                try value.encode(to: encoder)
            case .appCustomProductPageLocalization(let value):
                try value.encode(to: encoder)
            case .appEventLocalization(let value):
                try value.encode(to: encoder)
            case .appStoreVersionExperimentTreatmentLocalization(let value):
                try value.encode(to: encoder)
            case .appStoreVersionLocalization(let value):
                try value.encode(to: encoder)
            case .retentionMessageVersion(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
