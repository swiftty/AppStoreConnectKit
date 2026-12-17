import Foundation
import AppStoreConnectKit_Core

public struct BuildBetaNotificationResponse: Hashable, Codable, Sendable {
    public var data: BuildBetaNotification

    public var links: DocumentLinks

    public init(
        data: BuildBetaNotification,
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
