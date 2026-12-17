import Foundation
import AppStoreConnectKit_Core

public struct InAppPurchaseOfferCodeOneTimeUseCode: Hashable, Codable, Sendable {
    public var type: `Type` = .inAppPurchaseOfferCodeOneTimeUseCodes

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .inAppPurchaseOfferCodeOneTimeUseCodes,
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

extension InAppPurchaseOfferCodeOneTimeUseCode {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchaseOfferCodeOneTimeUseCodes
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var numberOfCodes: Int?

        public var createdDate: String?

        public var expirationDate: String?

        public var active: Bool?

        public var environment: OfferCodeEnvironment?

        public init(
            numberOfCodes: Int? = nil,
            createdDate: String? = nil,
            expirationDate: String? = nil,
            active: Bool? = nil,
            environment: OfferCodeEnvironment? = nil
        ) {
            self.numberOfCodes = numberOfCodes
            self.createdDate = createdDate
            self.expirationDate = expirationDate
            self.active = active
            self.environment = environment
        }

        private enum CodingKeys: String, CodingKey {
            case numberOfCodes
            case createdDate
            case expirationDate
            case active
            case environment
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var values: Values?

        public var createdByActor: CreatedByActor?

        public var deactivatedByActor: DeactivatedByActor?

        public init(
            values: Values? = nil,
            createdByActor: CreatedByActor? = nil,
            deactivatedByActor: DeactivatedByActor? = nil
        ) {
            self.values = values
            self.createdByActor = createdByActor
            self.deactivatedByActor = deactivatedByActor
        }

        private enum CodingKeys: String, CodingKey {
            case values
            case createdByActor
            case deactivatedByActor
        }
    }
}

extension InAppPurchaseOfferCodeOneTimeUseCode.Relationships {
    public struct Values: Hashable, Codable, Sendable {
        public var links: RelationshipLinks?

        public init(links: RelationshipLinks? = nil) {
            self.links = links
        }

        private enum CodingKeys: String, CodingKey {
            case links
        }
    }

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

extension InAppPurchaseOfferCodeOneTimeUseCode.Relationships.CreatedByActor {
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

extension InAppPurchaseOfferCodeOneTimeUseCode.Relationships.CreatedByActor.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case actors
    }
}

extension InAppPurchaseOfferCodeOneTimeUseCode.Relationships.DeactivatedByActor {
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

extension InAppPurchaseOfferCodeOneTimeUseCode.Relationships.DeactivatedByActor.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case actors
    }
}
