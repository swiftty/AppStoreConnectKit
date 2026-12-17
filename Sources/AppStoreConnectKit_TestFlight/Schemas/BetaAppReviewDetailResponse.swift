import Foundation
import AppStoreConnectKit_Core

public struct BetaAppReviewDetailResponse: Hashable, Codable, Sendable {
    public var data: BetaAppReviewDetail

    public var included: [App]?

    public var links: DocumentLinks

    public init(
        data: BetaAppReviewDetail,
        included: [App]? = nil,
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
