import Foundation
import AppStoreConnectKit_Core

public struct AppCategoryResponse: Hashable, Codable, Sendable {
    public var data: AppCategory

    public var included: [AppCategory]?

    public var links: DocumentLinks

    public init(
        data: AppCategory,
        included: [AppCategory]? = nil,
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
