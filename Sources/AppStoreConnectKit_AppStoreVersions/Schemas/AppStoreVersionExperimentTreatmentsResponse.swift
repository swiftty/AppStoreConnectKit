import Foundation
import AppStoreConnectKit_Core

public struct AppStoreVersionExperimentTreatmentsResponse: Hashable, Codable, Sendable {
    public var data: [AppStoreVersionExperimentTreatment]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [AppStoreVersionExperimentTreatment],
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

extension AppStoreVersionExperimentTreatmentsResponse {
    public enum Included: Hashable, Codable, Sendable {
        case appStoreVersionExperimentTreatmentLocalization(AppStoreVersionExperimentTreatmentLocalization)

        case appStoreVersionExperiment(AppStoreVersionExperiment)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .appStoreVersionExperimentTreatmentLocalization(try AppStoreVersionExperimentTreatmentLocalization(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appStoreVersionExperiment(try AppStoreVersionExperiment(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .appStoreVersionExperimentTreatmentLocalization(let value):
                try value.encode(to: encoder)
            case .appStoreVersionExperiment(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
