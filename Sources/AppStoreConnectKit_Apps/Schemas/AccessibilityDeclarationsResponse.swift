import Foundation
import AppStoreConnectKit_Core

public struct AccessibilityDeclarationsResponse: Hashable, Codable, Sendable {
    public var data: [AccessibilityDeclaration]

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [AccessibilityDeclaration],
        links: PagedDocumentLinks,
        meta: PagingInformation? = nil
    ) {
        self.data = data
        self.links = links
        self.meta = meta
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case links
        case meta
    }
}
