import Foundation

public struct CiGitUser: Hashable, Codable, Sendable {
    public var displayName: String?

    public var avatarUrl: URL?

    public init(
        displayName: String? = nil,
        avatarUrl: URL? = nil
    ) {
        self.displayName = displayName
        self.avatarUrl = avatarUrl
    }

    private enum CodingKeys: String, CodingKey {
        case displayName
        case avatarUrl
    }
}
