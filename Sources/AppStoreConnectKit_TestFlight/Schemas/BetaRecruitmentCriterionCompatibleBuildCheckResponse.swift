import Foundation
import AppStoreConnectKit_Core

public struct BetaRecruitmentCriterionCompatibleBuildCheckResponse: Hashable, Codable, Sendable {
    public var data: BetaRecruitmentCriterionCompatibleBuildCheck

    public var links: DocumentLinks

    public init(
        data: BetaRecruitmentCriterionCompatibleBuildCheck,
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
