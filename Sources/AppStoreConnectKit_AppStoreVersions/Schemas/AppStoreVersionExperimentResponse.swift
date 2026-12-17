import Foundation
import AppStoreConnectKit_Core

public struct AppStoreVersionExperimentResponse: Hashable, Codable, Sendable {
    public var data: AppStoreVersionExperiment

    public var included: [Included]?

    public var links: DocumentLinks

    public init(
        data: AppStoreVersionExperiment,
        included: [Included]? = nil,
        links: DocumentLinks
    ) {
        self.data = data
        self.included = included
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case included
        case links
    }
}

extension AppStoreVersionExperimentResponse {
    public enum Included: Hashable, Codable, Sendable {
        case appStoreVersionExperimentTreatment(AppStoreVersionExperimentTreatment)

        case appStoreVersion(AppStoreVersion)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .appStoreVersionExperimentTreatment(try AppStoreVersionExperimentTreatment(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appStoreVersion(try AppStoreVersion(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .appStoreVersionExperimentTreatment(let value):
                try value.encode(to: encoder)
            case .appStoreVersion(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
