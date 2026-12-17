import Foundation
import AppStoreConnectKit_Core

public struct CiWorkflowCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension CiWorkflowCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .ciWorkflows

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .ciWorkflows,
            attributes: Attributes,
            relationships: Relationships
        ) {
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case attributes
            case relationships
        }
    }
}

extension CiWorkflowCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case ciWorkflows
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String

        public var description: String

        public var branchStartCondition: CiBranchStartCondition?

        public var tagStartCondition: CiTagStartCondition?

        public var pullRequestStartCondition: CiPullRequestStartCondition?

        public var scheduledStartCondition: CiScheduledStartCondition?

        public var manualBranchStartCondition: CiManualBranchStartCondition?

        public var manualTagStartCondition: CiManualTagStartCondition?

        public var manualPullRequestStartCondition: CiManualPullRequestStartCondition?

        public var actions: [CiAction]

        public var isEnabled: Bool

        public var isLockedForEditing: Bool?

        public var clean: Bool

        public var containerFilePath: String

        public init(
            name: String,
            description: String,
            branchStartCondition: CiBranchStartCondition? = nil,
            tagStartCondition: CiTagStartCondition? = nil,
            pullRequestStartCondition: CiPullRequestStartCondition? = nil,
            scheduledStartCondition: CiScheduledStartCondition? = nil,
            manualBranchStartCondition: CiManualBranchStartCondition? = nil,
            manualTagStartCondition: CiManualTagStartCondition? = nil,
            manualPullRequestStartCondition: CiManualPullRequestStartCondition? = nil,
            actions: [CiAction],
            isEnabled: Bool,
            isLockedForEditing: Bool? = nil,
            clean: Bool,
            containerFilePath: String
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
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var product: Product

        public var repository: Repository

        public var xcodeVersion: XcodeVersion

        public var macOsVersion: MacOsVersion

        public init(
            product: Product,
            repository: Repository,
            xcodeVersion: XcodeVersion,
            macOsVersion: MacOsVersion
        ) {
            self.product = product
            self.repository = repository
            self.xcodeVersion = xcodeVersion
            self.macOsVersion = macOsVersion
        }

        private enum CodingKeys: String, CodingKey {
            case product
            case repository
            case xcodeVersion
            case macOsVersion
        }
    }
}

extension CiWorkflowCreateRequest.DataValue.Relationships {
    public struct Product: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Repository: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct XcodeVersion: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct MacOsVersion: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension CiWorkflowCreateRequest.DataValue.Relationships.Product {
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

extension CiWorkflowCreateRequest.DataValue.Relationships.Product.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case ciProducts
    }
}

extension CiWorkflowCreateRequest.DataValue.Relationships.Repository {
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

extension CiWorkflowCreateRequest.DataValue.Relationships.Repository.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case scmRepositories
    }
}

extension CiWorkflowCreateRequest.DataValue.Relationships.XcodeVersion {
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

extension CiWorkflowCreateRequest.DataValue.Relationships.XcodeVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case ciXcodeVersions
    }
}

extension CiWorkflowCreateRequest.DataValue.Relationships.MacOsVersion {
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

extension CiWorkflowCreateRequest.DataValue.Relationships.MacOsVersion.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case ciMacOsVersions
    }
}
