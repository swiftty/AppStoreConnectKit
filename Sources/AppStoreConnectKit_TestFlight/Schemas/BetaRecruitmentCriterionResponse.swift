import Foundation
import AppStoreConnectKit_Core

public struct BetaRecruitmentCriterionResponse: Hashable, Codable, Sendable {
    public var data: BetaRecruitmentCriterion

    public var links: DocumentLinks

    public init(
        data: BetaRecruitmentCriterion,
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
