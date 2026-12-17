import Foundation
import AppStoreConnectKit_Core

public struct InAppPurchaseOfferCodeCustomCode: Hashable, Codable, Sendable {
    public var type: `Type` = .inAppPurchaseOfferCodeCustomCodes

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .inAppPurchaseOfferCodeCustomCodes,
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

extension InAppPurchaseOfferCodeCustomCode {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchaseOfferCodeCustomCodes
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var customCode: String?

        public var numberOfCodes: Int?

        public var createdDate: String?

        public var expirationDate: String?

        public var active: Bool?

        public init(
            customCode: String? = nil,
            numberOfCodes: Int? = nil,
            createdDate: String? = nil,
            expirationDate: String? = nil,
            active: Bool? = nil
        ) {
            self.customCode = customCode
            self.numberOfCodes = numberOfCodes
            self.createdDate = createdDate
            self.expirationDate = expirationDate
            self.active = active
        }

        private enum CodingKeys: String, CodingKey {
            case customCode
            case numberOfCodes
            case createdDate
            case expirationDate
            case active
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var createdByActor: CreatedByActor?

        public var deactivatedByActor: DeactivatedByActor?

        public init(
            createdByActor: CreatedByActor? = nil,
            deactivatedByActor: DeactivatedByActor? = nil
        ) {
            self.createdByActor = createdByActor
            self.deactivatedByActor = deactivatedByActor
        }

        private enum CodingKeys: String, CodingKey {
            case createdByActor
            case deactivatedByActor
        }
    }
}

extension InAppPurchaseOfferCodeCustomCode.Relationships {
    public struct CreatedByActor: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct DeactivatedByActor: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension InAppPurchaseOfferCodeCustomCode.Relationships.CreatedByActor {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .actors

        public var id: String

        public init(
            type: `Type` = .actors,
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

extension InAppPurchaseOfferCodeCustomCode.Relationships.CreatedByActor.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case actors
    }
}

extension InAppPurchaseOfferCodeCustomCode.Relationships.DeactivatedByActor {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .actors

        public var id: String

        public init(
            type: `Type` = .actors,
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

extension InAppPurchaseOfferCodeCustomCode.Relationships.DeactivatedByActor.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case actors
    }
}
