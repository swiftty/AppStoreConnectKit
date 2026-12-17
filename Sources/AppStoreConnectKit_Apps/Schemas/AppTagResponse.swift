import Foundation
import AppStoreConnectKit_Core

public struct AppTagResponse: Hashable, Codable, Sendable {
    public var data: AppTag

    public var included: [Territory]?

    public var links: DocumentLinks

    public init(
        data: AppTag,
        included: [Territory]? = nil,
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
