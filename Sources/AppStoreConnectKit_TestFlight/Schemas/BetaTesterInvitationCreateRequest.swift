import Foundation

public struct BetaTesterInvitationCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension BetaTesterInvitationCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .betaTesterInvitations

        public var relationships: Relationships

        public init(
            type: `Type` = .betaTesterInvitations,
            relationships: Relationships
        ) {
            self.type = type
            self.relationships = relationships
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case relationships
        }
    }
}

extension BetaTesterInvitationCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaTesterInvitations
    }

    public struct Relationships: Hashable, Codable, Sendable {
        @available(*, deprecated)
        public var betaTester: BetaTester?

        public var app: App

        public init(
            betaTester: BetaTester? = nil,
            app: App
        ) {
            self.betaTester = betaTester
            self.app = app
        }

        private enum CodingKeys: String, CodingKey {
            case betaTester
            case app
        }
    }
}

extension BetaTesterInvitationCreateRequest.DataValue.Relationships {
    public struct BetaTester: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct App: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension BetaTesterInvitationCreateRequest.DataValue.Relationships.BetaTester {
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

extension BetaTesterInvitationCreateRequest.DataValue.Relationships.BetaTester.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaTesters
    }
}

extension BetaTesterInvitationCreateRequest.DataValue.Relationships.App {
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

extension BetaTesterInvitationCreateRequest.DataValue.Relationships.App.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}
