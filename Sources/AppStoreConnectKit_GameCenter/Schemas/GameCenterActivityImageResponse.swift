import Foundation
import AppStoreConnectKit_Core

public struct GameCenterActivityImageResponse: Hashable, Codable, Sendable {
    public var data: GameCenterActivityImage

    public var links: DocumentLinks

    public init(
        data: GameCenterActivityImage,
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
