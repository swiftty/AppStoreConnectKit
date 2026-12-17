import Foundation
import AppStoreConnectKit_Core

public struct BetaTesterInvitationResponse: Hashable, Codable, Sendable {
    public var data: BetaTesterInvitation

    public var links: DocumentLinks

    public init(
        data: BetaTesterInvitation,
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
