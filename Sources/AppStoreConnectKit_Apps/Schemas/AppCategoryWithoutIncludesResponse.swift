import Foundation
import AppStoreConnectKit_Core

public struct AppCategoryWithoutIncludesResponse: Hashable, Codable, Sendable {
    public var data: AppCategory

    public var links: DocumentLinks

    public init(
        data: AppCategory,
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
