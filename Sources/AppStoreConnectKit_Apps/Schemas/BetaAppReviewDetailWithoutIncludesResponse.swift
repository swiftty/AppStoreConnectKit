import Foundation
import AppStoreConnectKit_Core

public struct BetaAppReviewDetailWithoutIncludesResponse: Hashable, Codable, Sendable {
    public var data: BetaAppReviewDetail

    public var links: DocumentLinks

    public init(
        data: BetaAppReviewDetail,
        links: DocumentLinks
    ) {
        self.data = data
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case links
    }
}
