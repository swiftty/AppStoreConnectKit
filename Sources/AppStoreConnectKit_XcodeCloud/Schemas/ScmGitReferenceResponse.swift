import Foundation
import AppStoreConnectKit_Core

public struct ScmGitReferenceResponse: Hashable, Codable, Sendable {
    public var data: ScmGitReference

    public var included: [ScmRepository]?

    public var links: DocumentLinks

    public init(
        data: ScmGitReference,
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
