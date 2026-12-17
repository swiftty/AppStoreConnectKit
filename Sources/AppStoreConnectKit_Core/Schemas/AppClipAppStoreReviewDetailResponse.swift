import Foundation

public struct AppClipAppStoreReviewDetailResponse: Hashable, Codable, Sendable {
    public var data: AppClipAppStoreReviewDetail

    public var included: [AppClipDefaultExperience]?

    public var links: DocumentLinks

    public init(
        data: AppClipAppStoreReviewDetail,
        included: [AppClipDefaultExperience]? = nil,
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
