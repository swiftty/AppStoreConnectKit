import Foundation

public struct InAppPurchase: Hashable, Codable, Sendable {
    public var type: `Type` = .inAppPurchases

    public var id: String

    public var attributes: Attributes?

    public var relationships: Relationships?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .inAppPurchases,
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

extension InAppPurchase {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case inAppPurchases
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var referenceName: String?

        public var productId: String?

        public var inAppPurchaseType: InAppPurchaseType?

        public var state: State?

        public init(
            referenceName: String? = nil,
            productId: String? = nil,
            inAppPurchaseType: InAppPurchaseType? = nil,
            state: State? = nil
        ) {
            self.referenceName = referenceName
            self.productId = productId
            self.inAppPurchaseType = inAppPurchaseType
            self.state = state
        }

        private enum CodingKeys: String, CodingKey {
            case referenceName
            case productId
            case inAppPurchaseType
            case state
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var apps: Apps?

        public init(apps: Apps? = nil) {
            self.apps = apps
        }

        private enum CodingKeys: String, CodingKey {
            case apps
        }
    }
}

extension InAppPurchase.Attributes {
    public struct InAppPurchaseType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var automaticallyRenewableSubscription: Self { Self(rawValue: "AUTOMATICALLY_RENEWABLE_SUBSCRIPTION") }
        public static var nonConsumable: Self { Self(rawValue: "NON_CONSUMABLE") }
        public static var consumable: Self { Self(rawValue: "CONSUMABLE") }
        public static var nonRenewingSubscription: Self { Self(rawValue: "NON_RENEWING_SUBSCRIPTION") }
        public static var freeSubscription: Self { Self(rawValue: "FREE_SUBSCRIPTION") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }

    public struct State: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var created: Self { Self(rawValue: "CREATED") }
        public static var developerSignedOff: Self { Self(rawValue: "DEVELOPER_SIGNED_OFF") }
        public static var developerActionNeeded: Self { Self(rawValue: "DEVELOPER_ACTION_NEEDED") }
        public static var deletionInProgress: Self { Self(rawValue: "DELETION_IN_PROGRESS") }
        public static var approved: Self { Self(rawValue: "APPROVED") }
        public static var deleted: Self { Self(rawValue: "DELETED") }
        public static var removedFromSale: Self { Self(rawValue: "REMOVED_FROM_SALE") }
        public static var developerRemovedFromSale: Self { Self(rawValue: "DEVELOPER_REMOVED_FROM_SALE") }
        public static var waitingForUpload: Self { Self(rawValue: "WAITING_FOR_UPLOAD") }
        public static var processingContent: Self { Self(rawValue: "PROCESSING_CONTENT") }
        public static var replaced: Self { Self(rawValue: "REPLACED") }
        public static var rejected: Self { Self(rawValue: "REJECTED") }
        public static var waitingForScreenshot: Self { Self(rawValue: "WAITING_FOR_SCREENSHOT") }
        public static var prepareForSubmission: Self { Self(rawValue: "PREPARE_FOR_SUBMISSION") }
        public static var missingMetadata: Self { Self(rawValue: "MISSING_METADATA") }
        public static var readyToSubmit: Self { Self(rawValue: "READY_TO_SUBMIT") }
        public static var waitingForReview: Self { Self(rawValue: "WAITING_FOR_REVIEW") }
        public static var inReview: Self { Self(rawValue: "IN_REVIEW") }
        public static var pendingDeveloperRelease: Self { Self(rawValue: "PENDING_DEVELOPER_RELEASE") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension InAppPurchase.Relationships {
    public struct Apps: Hashable, Codable, Sendable {
        public var meta: PagingInformation?

        public var data: [DataValue]?

        public init(
            meta: PagingInformation? = nil,
            data: [DataValue]? = nil
        ) {
            self.meta = meta
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case meta
            case data
        }
    }
}

extension InAppPurchase.Relationships.Apps {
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

extension InAppPurchase.Relationships.Apps.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}
