import Foundation
import AppStoreConnectKit_Core

public struct BetaAppReviewSubmissionWithoutIncludesResponse: Hashable, Codable, Sendable {
    public var data: BetaAppReviewSubmission

    public var links: DocumentLinks

    public init(
        data: BetaAppReviewSubmission,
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
