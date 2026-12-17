import Foundation
import AppStoreConnectKit_Core

public struct ScmPullRequestResponse: Hashable, Codable, Sendable {
    public var data: ScmPullRequest

    public var included: [ScmRepository]?

    public var links: DocumentLinks

    public init(
        data: ScmPullRequest,
        included: [ScmRepository]? = nil,
        links: DocumentLinks
    ) {
        self.data = data
        self.included = included
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case included
        case links
    }
}
