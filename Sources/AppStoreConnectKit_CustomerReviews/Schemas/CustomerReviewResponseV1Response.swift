import Foundation
import AppStoreConnectKit_Core

public struct CustomerReviewResponseV1Response: Hashable, Codable, Sendable {
    public var data: CustomerReviewResponseV1

    public var included: [CustomerReview]?

    public var links: DocumentLinks

    public init(
        data: CustomerReviewResponseV1,
        included: [CustomerReview]? = nil,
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
