import Foundation

public struct BetaGroupCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension BetaGroupCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .betaGroups

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .betaGroups,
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

extension BetaGroupCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaGroups
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String

        public var isInternalGroup: Bool?

        public var hasAccessToAllBuilds: Bool?

        public var publicLinkEnabled: Bool?

        public var publicLinkLimitEnabled: Bool?

        public var publicLinkLimit: Int?

        public var feedbackEnabled: Bool?

        public init(
            name: String,
            isInternalGroup: Bool? = nil,
            hasAccessToAllBuilds: Bool? = nil,
            publicLinkEnabled: Bool? = nil,
            publicLinkLimitEnabled: Bool? = nil,
            publicLinkLimit: Int? = nil,
            feedbackEnabled: Bool? = nil
        ) {
            self.name = name
            self.isInternalGroup = isInternalGroup
            self.hasAccessToAllBuilds = hasAccessToAllBuilds
            self.publicLinkEnabled = publicLinkEnabled
            self.publicLinkLimitEnabled = publicLinkLimitEnabled
            self.publicLinkLimit = publicLinkLimit
            self.feedbackEnabled = feedbackEnabled
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case isInternalGroup
            case hasAccessToAllBuilds
            case publicLinkEnabled
            case publicLinkLimitEnabled
            case publicLinkLimit
            case feedbackEnabled
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var app: App

        public var builds: Builds?

        public var betaTesters: BetaTesters?

        public init(
            app: App,
            builds: Builds? = nil,
            betaTesters: BetaTesters? = nil
        ) {
            self.app = app
            self.builds = builds
            self.betaTesters = betaTesters
        }

        private enum CodingKeys: String, CodingKey {
            case app
            case builds
            case betaTesters
        }
    }
}

extension BetaGroupCreateRequest.DataValue.Relationships {
    public struct App: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Builds: Hashable, Codable, Sendable {
        public var data: [DataValue]?

        public init(data: [DataValue]? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct BetaTesters: Hashable, Codable, Sendable {
        public var data: [DataValue]?

        public init(data: [DataValue]? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension BetaGroupCreateRequest.DataValue.Relationships.App {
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

extension BetaGroupCreateRequest.DataValue.Relationships.App.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}

extension BetaGroupCreateRequest.DataValue.Relationships.Builds {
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

extension BetaGroupCreateRequest.DataValue.Relationships.Builds.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case builds
    }
}

extension BetaGroupCreateRequest.DataValue.Relationships.BetaTesters {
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

extension BetaGroupCreateRequest.DataValue.Relationships.BetaTesters.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaTesters
    }
}
