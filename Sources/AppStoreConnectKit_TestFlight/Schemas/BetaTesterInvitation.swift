import Foundation
import AppStoreConnectKit_Core

public struct BetaTesterInvitation: Hashable, Codable, Sendable {
    public var type: `Type` = .betaTesterInvitations

    public var id: String

    public var links: ResourceLinks?

    public init(
        type: `Type` = .betaTesterInvitations,
        id: String,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case links
    }
}

extension BetaTesterInvitation {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaTesterInvitations
    }
}
