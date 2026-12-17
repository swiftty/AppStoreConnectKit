import Foundation
import AppStoreConnectKit_Core

public struct BetaAppReviewSubmissionResponse: Hashable, Codable, Sendable {
    public var data: BetaAppReviewSubmission

    public var included: [Build]?

    public var links: DocumentLinks

    public init(
        data: BetaAppReviewSubmission,
        included: [Build]? = nil,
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
