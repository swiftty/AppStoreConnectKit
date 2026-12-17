import Foundation

public struct BetaGroupUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension BetaGroupUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .betaGroups

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .betaGroups,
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

extension BetaGroupUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaGroups
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String?

        public var publicLinkEnabled: Bool?

        public var publicLinkLimitEnabled: Bool?

        public var publicLinkLimit: Int?

        public var feedbackEnabled: Bool?

        public var iosBuildsAvailableForAppleSiliconMac: Bool?

        public var iosBuildsAvailableForAppleVision: Bool?

        public init(
            name: String? = nil,
            publicLinkEnabled: Bool? = nil,
            publicLinkLimitEnabled: Bool? = nil,
            publicLinkLimit: Int? = nil,
            feedbackEnabled: Bool? = nil,
            iosBuildsAvailableForAppleSiliconMac: Bool? = nil,
            iosBuildsAvailableForAppleVision: Bool? = nil
        ) {
            self.name = name
            self.publicLinkEnabled = publicLinkEnabled
            self.publicLinkLimitEnabled = publicLinkLimitEnabled
            self.publicLinkLimit = publicLinkLimit
            self.feedbackEnabled = feedbackEnabled
            self.iosBuildsAvailableForAppleSiliconMac = iosBuildsAvailableForAppleSiliconMac
            self.iosBuildsAvailableForAppleVision = iosBuildsAvailableForAppleVision
        }

        private enum CodingKeys: String, CodingKey {
            case name
            case publicLinkEnabled
            case publicLinkLimitEnabled
            case publicLinkLimit
            case feedbackEnabled
            case iosBuildsAvailableForAppleSiliconMac
            case iosBuildsAvailableForAppleVision
        }
    }
}
