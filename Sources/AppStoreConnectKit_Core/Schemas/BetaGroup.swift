import Foundation

public struct BetaGroup: Hashable, Codable, Sendable {
    public var type: `Type` = .betaGroups

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .betaGroups,
        id: String,
        attributes: Attributes? = nil,
        relationships: Relationships? = nil,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.attributes = attributes
        self.relationships = relationships
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case attributes
        case relationships
        case links
    }
}

extension BetaGroup {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaGroups
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String?

        public var createdDate: String?

        public var isInternalGroup: Bool?

        public var hasAccessToAllBuilds: Bool?

        public var publicLinkEnabled: Bool?

        public var publicLinkId: String?

        public var publicLinkLimitEnabled: Bool?

        public var publicLinkLimit: Int?

        public var publicLink: String?

        public var feedbackEnabled: Bool?

        public var iosBuildsAvailableForAppleSiliconMac: Bool?

        public var iosBuildsAvailableForAppleVision: Bool?

        public init(
            name: String? = nil,
            createdDate: String? = nil,
            isInternalGroup: Bool? = nil,
            hasAccessToAllBuilds: Bool? = nil,
            publicLinkEnabled: Bool? = nil,
            publicLinkId: String? = nil,
            publicLinkLimitEnabled: Bool? = nil,
            publicLinkLimit: Int? = nil,
            publicLink: String? = nil,
            feedbackEnabled: Bool? = nil,
            iosBuildsAvailableForAppleSiliconMac: Bool? = nil,
            iosBuildsAvailableForAppleVision: Bool? = nil
        ) {
            self.name = name
            self.createdDate = createdDate
            self.isInternalGroup = isInternalGroup
            self.hasAccessToAllBuilds = hasAccessToAllBuilds
            self.publicLinkEnabled = publicLinkEnabled
            self.publicLinkId = publicLinkId
            self.publicLinkLimitEnabled = publicLinkLimitEnabled
            self.publicLinkLimit = publicLinkLimit
            self.publicLink = publicLink
            self.feedbackEnabled = feedbackEnabled
            self.iosBuildsAvailableForAppleSiliconMac = iosBuildsAvailableForAppleSiliconMac
            self.iosBuildsAvailableForAppleVision = iosBuildsAvailableForAppleVision
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case createdDate
            case isInternalGroup
            case hasAccessToAllBuilds
            case publicLinkEnabled
            case publicLinkId
            case publicLinkLimitEnabled
            case publicLinkLimit
            case publicLink
            case feedbackEnabled
            case iosBuildsAvailableForAppleSiliconMac
            case iosBuildsAvailableForAppleVision
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var app: App?

        public var builds: Builds?

        public var betaTesters: BetaTesters?

        public var betaRecruitmentCriteria: BetaRecruitmentCriteria?

        public var betaRecruitmentCriterionCompatibleBuildCheck: BetaRecruitmentCriterionCompatibleBuildCheck?

        public init(
            app: App? = nil,
            builds: Builds? = nil,
            betaTesters: BetaTesters? = nil,
            betaRecruitmentCriteria: BetaRecruitmentCriteria? = nil,
            betaRecruitmentCriterionCompatibleBuildCheck: BetaRecruitmentCriterionCompatibleBuildCheck? = nil
        ) {
            self.app = app
            self.builds = builds
            self.betaTesters = betaTesters
            self.betaRecruitmentCriteria = betaRecruitmentCriteria
            self.betaRecruitmentCriterionCompatibleBuildCheck = betaRecruitmentCriterionCompatibleBuildCheck
        }

        private enum CodingKeys: String, CodingKey {
            case app
            case builds
            case betaTesters
            case betaRecruitmentCriteria
            case betaRecruitmentCriterionCompatibleBuildCheck
        }
    }
}

extension BetaGroup.Relationships {
    public struct App: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var data: DataValue?

        public init(
            links: RelationshipLinks? = nil,
            data: DataValue? = nil
        ) {
            self.links = links
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case data
        }
    }

    public struct Builds: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct BetaTesters: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            links: RelationshipLinks? = nil,
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.links = links
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case meta
            case data
        }
    }

    public struct BetaRecruitmentCriteria: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public var data: DataValue?

        public init(
            links: RelationshipLinks? = nil,
            data: DataValue? = nil
        ) {
            self.links = links
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case links
            case data
        }
    }

    public struct BetaRecruitmentCriterionCompatibleBuildCheck: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }
}

extension BetaGroup.Relationships.App {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .apps

        public var id: String

        public init(
            type: `Type` = .apps,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension BetaGroup.Relationships.App.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}

extension BetaGroup.Relationships.Builds {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .builds

        public var id: String

        public init(
            type: `Type` = .builds,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension BetaGroup.Relationships.Builds.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case builds
    }
}

extension BetaGroup.Relationships.BetaTesters {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .betaTesters

        public var id: String

        public init(
            type: `Type` = .betaTesters,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension BetaGroup.Relationships.BetaTesters.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaTesters
    }
}

extension BetaGroup.Relationships.BetaRecruitmentCriteria {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .betaRecruitmentCriteria

        public var id: String

        public init(
            type: `Type` = .betaRecruitmentCriteria,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension BetaGroup.Relationships.BetaRecruitmentCriteria.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaRecruitmentCriteria
    }
}
