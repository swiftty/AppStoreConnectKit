import Foundation
import AppStoreConnectKit_Core

public struct SubscriptionGracePeriodUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension SubscriptionGracePeriodUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .subscriptionGracePeriods

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .subscriptionGracePeriods,
            id: String,
            attributes: Attributes? = nil
        ) {
            self.type = type
            self.id = id
            self.attributes = attributes
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
            case attributes
        }
    }
}

extension SubscriptionGracePeriodUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case subscriptionGracePeriods
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var optIn: Bool?

        public var sandboxOptIn: Bool?

        public var duration: SubscriptionGracePeriodDuration?

        public var renewalType: RenewalType?

        public init(
            optIn: Bool? = nil,
            sandboxOptIn: Bool? = nil,
            duration: SubscriptionGracePeriodDuration? = nil,
            renewalType: RenewalType? = nil
        ) {
            self.optIn = optIn
            self.sandboxOptIn = sandboxOptIn
            self.duration = duration
            self.renewalType = renewalType
        }

        private enum CodingKeys: String, CodingKey {
            case optIn
            case sandboxOptIn
            case duration
            case renewalType
        }
    }
}

extension SubscriptionGracePeriodUpdateRequest.DataValue.Attributes {
    public struct RenewalType: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var allRenewals: Self { Self(rawValue: "ALL_RENEWALS") }
        public static var paidToPaidOnly: Self { Self(rawValue: "PAID_TO_PAID_ONLY") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}
