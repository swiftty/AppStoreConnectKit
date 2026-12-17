import Foundation
import AppStoreConnectKit_Core

public struct GameCenterDetailPlayerResponse: Hashable, Codable, Sendable {
    public var data: GameCenterDetailPlayer

    public var links: DocumentLinks

    public init(
        data: GameCenterDetailPlayer,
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
