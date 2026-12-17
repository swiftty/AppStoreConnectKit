import Foundation
import AppStoreConnectKit_Core

public struct CiBuildActionResponse: Hashable, Codable, Sendable {
    public var data: CiBuildAction

    public var included: [CiBuildRun]?

    public var links: DocumentLinks

    public init(
        data: CiBuildAction,
        included: [CiBuildRun]? = nil,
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
