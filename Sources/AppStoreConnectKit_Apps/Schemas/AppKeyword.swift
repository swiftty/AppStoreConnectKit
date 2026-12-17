import Foundation
import AppStoreConnectKit_Core

public struct AppKeyword: Hashable, Codable, Sendable {
    public var type: `Type` = .appKeywords

    public var id: String

    public var links: ResourceLinks?

    public init(
        type: `Type` = .appKeywords,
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

extension AppKeyword {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appKeywords
    }
}
