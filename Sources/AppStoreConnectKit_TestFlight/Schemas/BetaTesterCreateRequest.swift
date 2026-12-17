import Foundation

public struct BetaTesterCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension BetaTesterCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .betaTesters

        public var attributes: Attributes

        public var relationships: Relationships?

        public init(
            type: `Type` = .betaTesters,
            attributes: Attributes,
            relationships: Relationships? = nil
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

extension BetaTesterCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaTesters
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var firstName: String?

        public var lastName: String?

        public var email: String

        public init(
            firstName: String? = nil,
            lastName: String? = nil,
            email: String
        ) {
            self.firstName = firstName
            self.lastName = lastName
            self.email = email
        }

        private enum CodingKeys: String, CodingKey {
            case firstName
            case lastName
            case email
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var betaGroups: BetaGroups?

        public var builds: Builds?

        public init(
            betaGroups: BetaGroups? = nil,
            builds: Builds? = nil
        ) {
            self.betaGroups = betaGroups
            self.builds = builds
        }

        private enum CodingKeys: String, CodingKey {
            case betaGroups
            case builds
        }
    }
}

extension BetaTesterCreateRequest.DataValue.Relationships {
    public struct BetaGroups: Hashable, Codable, Sendable {
        public var data: [DataValue]?

        public init(data: [DataValue]? = nil) {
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
}

extension BetaTesterCreateRequest.DataValue.Relationships.BetaGroups {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .betaGroups

        public var id: String

        public init(
            type: `Type` = .betaGroups,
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

extension BetaTesterCreateRequest.DataValue.Relationships.BetaGroups.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaGroups
    }
}

extension BetaTesterCreateRequest.DataValue.Relationships.Builds {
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

extension BetaTesterCreateRequest.DataValue.Relationships.Builds.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case builds
    }
}
