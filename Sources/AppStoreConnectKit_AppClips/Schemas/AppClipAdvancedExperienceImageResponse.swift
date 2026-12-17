import Foundation
import AppStoreConnectKit_Core

public struct AppClipAdvancedExperienceImageResponse: Hashable, Codable, Sendable {
    public var data: AppClipAdvancedExperienceImage

    public var links: DocumentLinks

    public init(
        data: AppClipAdvancedExperienceImage,
        links: DocumentLinks
    ) {
        self.data = data
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case links
    }
}
