import Foundation

public struct AppScreenshotSetsResponse: Hashable, Codable, Sendable {
    public var data: [AppScreenshotSet]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [AppScreenshotSet],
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

extension AppScreenshotSetsResponse {
    public enum Included: Hashable, Codable, Sendable {
        case appCustomProductPageLocalization(AppCustomProductPageLocalization)

        case appScreenshot(AppScreenshot)

        case appStoreVersionExperimentTreatmentLocalization(AppStoreVersionExperimentTreatmentLocalization)

        case appStoreVersionLocalization(AppStoreVersionLocalization)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .appCustomProductPageLocalization(try AppCustomProductPageLocalization(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appScreenshot(try AppScreenshot(from: decoder))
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
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .appCustomProductPageLocalization(let value):
                try value.encode(to: encoder)
            case .appScreenshot(let value):
                try value.encode(to: encoder)
            case .appStoreVersionExperimentTreatmentLocalization(let value):
                try value.encode(to: encoder)
            case .appStoreVersionLocalization(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
