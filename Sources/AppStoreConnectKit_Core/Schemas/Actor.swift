import Foundation

public struct Actor: Hashable, Codable, Sendable {
    public var type: `Type` = .actors

    public var id: String

    public var attributes: Attributes?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .actors,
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

extension Actor {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case actors
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var actorType: ActorType?

        public var userFirstName: String?

        public var userLastName: String?

        public var userEmail: String?

        public var apiKeyId: String?

        public init(
            actorType: ActorType? = nil,
            userFirstName: String? = nil,
            userLastName: String? = nil,
            userEmail: String? = nil,
            apiKeyId: String? = nil
        ) {
            self.actorType = actorType
            self.userFirstName = userFirstName
            self.userLastName = userLastName
            self.userEmail = userEmail
            self.apiKeyId = apiKeyId
        }

        private enum CodingKeys: String, CodingKey {
            case actorType
            case userFirstName
            case userLastName
            case userEmail
            case apiKeyId
        }
    }
}

extension Actor.Attributes {
    public struct ActorType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var user: Self { Self(rawValue: "USER") }
        public static var aPIKey: Self { Self(rawValue: "API_KEY") }
        public static var xcodeCloud: Self { Self(rawValue: "XCODE_CLOUD") }
        public static var apple: Self { Self(rawValue: "APPLE") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}
