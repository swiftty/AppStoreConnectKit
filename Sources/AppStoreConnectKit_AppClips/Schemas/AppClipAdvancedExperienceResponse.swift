import Foundation
import AppStoreConnectKit_Core

public struct AppClipAdvancedExperienceResponse: Hashable, Codable, Sendable {
    public var data: AppClipAdvancedExperience

    public var included: [Included]?

    public var links: DocumentLinks

    public init(
        data: AppClipAdvancedExperience,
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

extension AppClipAdvancedExperienceResponse {
    public enum Included: Hashable, Codable, Sendable {
        case appClipAdvancedExperienceImage(AppClipAdvancedExperienceImage)

        case appClipAdvancedExperienceLocalization(AppClipAdvancedExperienceLocalization)

        case appClip(AppClip)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .appClipAdvancedExperienceImage(try AppClipAdvancedExperienceImage(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appClipAdvancedExperienceLocalization(try AppClipAdvancedExperienceLocalization(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appClip(try AppClip(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .appClipAdvancedExperienceImage(let value):
                try value.encode(to: encoder)
            case .appClipAdvancedExperienceLocalization(let value):
                try value.encode(to: encoder)
            case .appClip(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
