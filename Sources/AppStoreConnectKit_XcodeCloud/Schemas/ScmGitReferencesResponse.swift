import Foundation
import AppStoreConnectKit_Core

public struct ScmGitReferencesResponse: Hashable, Codable, Sendable {
    public var data: [ScmGitReference]

    public var included: [ScmRepository]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [ScmGitReference],
        included: [ScmRepository]? = nil,
        links: PagedDocumentLinks,
        meta: PagingInformation? = nil
    ) {
        self.data = data
        self.included = included
        self.links = links
        self.meta = meta
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case included
        case links
        case meta
    }
}
