import Foundation
import AppStoreConnectKit_Core

public struct AppStoreReviewAttachmentResponse: Hashable, Codable, Sendable {
    public var data: AppStoreReviewAttachment

    public var included: [AppStoreReviewDetail]?

    public var links: DocumentLinks

    public init(
        data: AppStoreReviewAttachment,
        included: [AppStoreReviewDetail]? = nil,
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
