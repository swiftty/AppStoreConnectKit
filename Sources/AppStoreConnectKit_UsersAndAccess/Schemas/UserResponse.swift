import Foundation
import AppStoreConnectKit_Core

public struct UserResponse: Hashable, Codable, Sendable {
    public var data: User

    public var included: [App]?

    public var links: DocumentLinks

    public init(
        data: User,
        included: [App]? = nil,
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
