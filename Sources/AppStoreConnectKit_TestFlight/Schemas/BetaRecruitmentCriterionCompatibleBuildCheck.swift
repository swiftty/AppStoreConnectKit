import Foundation
import AppStoreConnectKit_Core

public struct BetaRecruitmentCriterionCompatibleBuildCheck: Hashable, Codable, Sendable {
    public var type: `Type` = .betaRecruitmentCriterionCompatibleBuildChecks

    public var id: String

    public var attributes: Attributes?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .betaRecruitmentCriterionCompatibleBuildChecks,
        id: String,
        attributes: Attributes? = nil,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.attributes = attributes
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case attributes
        case links
    }
}

extension BetaRecruitmentCriterionCompatibleBuildCheck {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaRecruitmentCriterionCompatibleBuildChecks
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var hasCompatibleBuild: Bool?

        public init(hasCompatibleBuild: Bool? = nil) {
            self.hasCompatibleBuild = hasCompatibleBuild
        }

        private enum CodingKeys: String, CodingKey {
            case hasCompatibleBuild
        }
    }
}
