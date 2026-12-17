import Foundation

public struct ScmProviderType: Hashable, Codable, Sendable {
    public var kind: Kind?

    public var displayName: String?

    public var isOnPremise: Bool?

    public init(
        kind: Kind? = nil,
        displayName: String? = nil,
        isOnPremise: Bool? = nil
    ) {
        self.kind = kind
        self.displayName = displayName
        self.isOnPremise = isOnPremise
    }

    private enum CodingKeys: String, CodingKey {
        case kind
        case displayName
        case isOnPremise
    }
}

extension ScmProviderType {
    public struct Kind: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var bitbucketCloud: Self { Self(rawValue: "BITBUCKET_CLOUD") }
        public static var bitbucketServer: Self { Self(rawValue: "BITBUCKET_SERVER") }
        public static var githubCloud: Self { Self(rawValue: "GITHUB_CLOUD") }
        public static var githubEnterprise: Self { Self(rawValue: "GITHUB_ENTERPRISE") }
        public static var gitlabCloud: Self { Self(rawValue: "GITLAB_CLOUD") }
        public static var gitlabSelfManaged: Self { Self(rawValue: "GITLAB_SELF_MANAGED") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}
