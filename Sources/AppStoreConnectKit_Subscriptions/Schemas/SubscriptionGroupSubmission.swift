import Foundation
import AppStoreConnectKit_Core

public struct SubscriptionGroupSubmission: Hashable, Codable, Sendable {
    public var type: `Type` = .subscriptionGroupSubmissions

    public var id: String

    public var links: ResourceLinks?

    public init(
        type: `Type` = .subscriptionGroupSubmissions,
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

extension SubscriptionGroupSubmission {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionGroupSubmissions
    }
}
