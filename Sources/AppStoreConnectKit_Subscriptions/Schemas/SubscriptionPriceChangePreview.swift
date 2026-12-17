import Foundation
import AppStoreConnectKit_Core

public struct SubscriptionPriceChangePreview: Hashable, Codable, Sendable {
    public var type: `Type` = .subscriptionPriceChangePreviews

    public var id: String

    public var attributes: Attributes?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .subscriptionPriceChangePreviews,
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

extension SubscriptionPriceChangePreview {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionPriceChangePreviews
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var changeResults: [ChangeResults]?

        public init(changeResults: [ChangeResults]? = nil) {
            self.changeResults = changeResults
        }

        private enum CodingKeys: String, CodingKey {
            case changeResults
        }
    }
}

extension SubscriptionPriceChangePreview.Attributes {
    public struct ChangeResults: Hashable, Codable, Sendable {
        public var territoryId: String?

        public var changeType: ChangeType?

        public init(
            territoryId: String? = nil,
            changeType: ChangeType? = nil
        ) {
            self.territoryId = territoryId
            self.changeType = changeType
        }

        private enum CodingKeys: String, CodingKey {
            case territoryId
            case changeType
        }
    }
}

extension SubscriptionPriceChangePreview.Attributes.ChangeResults {
    public struct ChangeType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var increasePreservable: Self { Self(rawValue: "INCREASE_PRESERVABLE") }
        public static var decreaseNotPreservable: Self { Self(rawValue: "DECREASE_NOT_PRESERVABLE") }
        public static var mixedNotPreservable: Self { Self(rawValue: "MIXED_NOT_PRESERVABLE") }
        public static var noChange: Self { Self(rawValue: "NO_CHANGE") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}
