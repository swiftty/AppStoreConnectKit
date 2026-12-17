import Foundation

public struct RetentionMessageVersion: Hashable, Codable, Sendable {
    public var type: `Type` = .retentionMessageVersions

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .retentionMessageVersions,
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

extension RetentionMessageVersion {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case retentionMessageVersions
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var state: State?

        public init(state: State? = nil) {
            self.state = state
        }

        private enum CodingKeys: String, CodingKey {
            case state
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var retentionMessage: RetentionMessage?

        public var localizations: Localizations?

        public var placement: Placement?

        public init(
            retentionMessage: RetentionMessage? = nil,
            localizations: Localizations? = nil,
            placement: Placement? = nil
        ) {
            self.retentionMessage = retentionMessage
            self.localizations = localizations
            self.placement = placement
        }

        private enum CodingKeys: String, CodingKey {
            case retentionMessage
            case localizations
            case placement
        }
    }
}

extension RetentionMessageVersion.Attributes {
    public struct State: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var prepareForSubmission: Self { Self(rawValue: "PREPARE_FOR_SUBMISSION") }
        public static var readyForReview: Self { Self(rawValue: "READY_FOR_REVIEW") }
        public static var waitingForReview: Self { Self(rawValue: "WAITING_FOR_REVIEW") }
        public static var inReview: Self { Self(rawValue: "IN_REVIEW") }
        public static var developerRejected: Self { Self(rawValue: "DEVELOPER_REJECTED") }
        public static var rejected: Self { Self(rawValue: "REJECTED") }
        public static var accepted: Self { Self(rawValue: "ACCEPTED") }
        public static var approved: Self { Self(rawValue: "APPROVED") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension RetentionMessageVersion.Relationships {
    public struct RetentionMessage: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Localizations: Hashable, Codable, Sendable {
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

    public struct Placement: Hashable, Codable, Sendable {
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
}

extension RetentionMessageVersion.Relationships.RetentionMessage {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .retentionMessages

        public var id: String

        public init(
            type: `Type` = .retentionMessages,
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

extension RetentionMessageVersion.Relationships.RetentionMessage.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case retentionMessages
    }
}

extension RetentionMessageVersion.Relationships.Localizations {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .retentionMessageLocalizations

        public var id: String

        public init(
            type: `Type` = .retentionMessageLocalizations,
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

extension RetentionMessageVersion.Relationships.Localizations.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case retentionMessageLocalizations
    }
}

extension RetentionMessageVersion.Relationships.Placement {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appAssetLibraryPlacements

        public var id: String

        public init(
            type: `Type` = .appAssetLibraryPlacements,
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

extension RetentionMessageVersion.Relationships.Placement.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appAssetLibraryPlacements
    }
}
