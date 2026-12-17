import Foundation
import AppStoreConnectKit_Core

public struct AppStoreVersionReleaseRequest: Hashable, Codable, Sendable {
    public var type: `Type` = .appStoreVersionReleaseRequests

    public var id: String

    public var links: ResourceLinks?

    public init(
        type: `Type` = .appStoreVersionReleaseRequests,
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

extension AppStoreVersionReleaseRequest {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionReleaseRequests
    }
}
