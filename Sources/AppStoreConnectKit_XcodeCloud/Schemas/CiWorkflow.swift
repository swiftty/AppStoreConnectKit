import Foundation
import AppStoreConnectKit_Core

public struct CiWorkflow: Hashable, Codable, Sendable {
    public var type: `Type` = .ciWorkflows

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .ciWorkflows,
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

extension CiWorkflow {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case ciWorkflows
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String?

        public var description: String?

        public var branchStartCondition: CiBranchStartCondition?

        public var tagStartCondition: CiTagStartCondition?

        public var pullRequestStartCondition: CiPullRequestStartCondition?

        public var scheduledStartCondition: CiScheduledStartCondition?

        public var manualBranchStartCondition: CiManualBranchStartCondition?

        public var manualTagStartCondition: CiManualTagStartCondition?

        public var manualPullRequestStartCondition: CiManualPullRequestStartCondition?

        public var actions: [CiAction]?

        public var isEnabled: Bool?

        public var isLockedForEditing: Bool?

        public var clean: Bool?

        public var containerFilePath: String?

        public var lastModifiedDate: String?

        public init(
            name: String? = nil,
            description: String? = nil,
            branchStartCondition: CiBranchStartCondition? = nil,
            tagStartCondition: CiTagStartCondition? = nil,
            pullRequestStartCondition: CiPullRequestStartCondition? = nil,
            scheduledStartCondition: CiScheduledStartCondition? = nil,
            manualBranchStartCondition: CiManualBranchStartCondition? = nil,
            manualTagStartCondition: CiManualTagStartCondition? = nil,
            manualPullRequestStartCondition: CiManualPullRequestStartCondition? = nil,
            actions: [CiAction]? = nil,
            isEnabled: Bool? = nil,
            isLockedForEditing: Bool? = nil,
            clean: Bool? = nil,
            containerFilePath: String? = nil,
            lastModifiedDate: String? = nil
        ) {
            self.name = name
            self.description = description
            self.branchStartCondition = branchStartCondition
            self.tagStartCondition = tagStartCondition
            self.pullRequestStartCondition = pullRequestStartCondition
            self.scheduledStartCondition = scheduledStartCondition
            self.manualBranchStartCondition = manualBranchStartCondition
            self.manualTagStartCondition = manualTagStartCondition
            self.manualPullRequestStartCondition = manualPullRequestStartCondition
            self.actions = actions
            self.isEnabled = isEnabled
            self.isLockedForEditing = isLockedForEditing
            self.clean = clean
            self.containerFilePath = containerFilePath
            self.lastModifiedDate = lastModifiedDate
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case description
            case branchStartCondition
            case tagStartCondition
            case pullRequestStartCondition
            case scheduledStartCondition
            case manualBranchStartCondition
            case manualTagStartCondition
            case manualPullRequestStartCondition
            case actions
            case isEnabled
            case isLockedForEditing
            case clean
            case containerFilePath
            case lastModifiedDate
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var product: Product?

        public var repository: Repository?

        public var xcodeVersion: XcodeVersion?

        public var macOsVersion: MacOsVersion?

        public var buildRuns: BuildRuns?

        public init(
            product: Product? = nil,
            repository: Repository? = nil,
            xcodeVersion: XcodeVersion? = nil,
            macOsVersion: MacOsVersion? = nil,
            buildRuns: BuildRuns? = nil
        ) {
            self.product = product
            self.repository = repository
            self.xcodeVersion = xcodeVersion
            self.macOsVersion = macOsVersion
            self.buildRuns = buildRuns
        }

        private enum CodingKeys: String, CodingKey {
            case product
            case repository
            case xcodeVersion
            case macOsVersion
            case buildRuns
        }
    }
}

extension CiWorkflow.Relationships {
    public struct Product: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Repository: Hashable, Codable, Sendable {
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

    public struct XcodeVersion: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct MacOsVersion: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct BuildRuns: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }
}

extension CiWorkflow.Relationships.Product {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .ciProducts

        public var id: String

        public init(
            type: `Type` = .ciProducts,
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

extension CiWorkflow.Relationships.Product.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case ciProducts
    }
}

extension CiWorkflow.Relationships.Repository {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .scmRepositories

        public var id: String

        public init(
            type: `Type` = .scmRepositories,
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

extension CiWorkflow.Relationships.Repository.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case scmRepositories
    }
}

extension CiWorkflow.Relationships.XcodeVersion {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .ciXcodeVersions

        public var id: String

        public init(
            type: `Type` = .ciXcodeVersions,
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

extension CiWorkflow.Relationships.XcodeVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case ciXcodeVersions
    }
}

extension CiWorkflow.Relationships.MacOsVersion {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .ciMacOsVersions

        public var id: String

        public init(
            type: `Type` = .ciMacOsVersions,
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

extension CiWorkflow.Relationships.MacOsVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case ciMacOsVersions
    }
}
