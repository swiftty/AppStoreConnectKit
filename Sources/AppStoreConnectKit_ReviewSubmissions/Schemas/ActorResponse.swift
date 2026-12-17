import Foundation
import AppStoreConnectKit_Core

public struct ActorResponse: Hashable, Codable, Sendable {
    public var data: Actor

    public var links: DocumentLinks

    public init(
        data: Actor,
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
