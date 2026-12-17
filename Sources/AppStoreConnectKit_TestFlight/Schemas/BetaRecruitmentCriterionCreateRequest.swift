import Foundation
import AppStoreConnectKit_Core

public struct BetaRecruitmentCriterionCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension BetaRecruitmentCriterionCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .betaRecruitmentCriteria

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .betaRecruitmentCriteria,
            attributes: Attributes,
            relationships: Relationships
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

extension BetaRecruitmentCriterionCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaRecruitmentCriteria
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var deviceFamilyOsVersionFilters: [DeviceFamilyOsVersionFilter]

        public init(deviceFamilyOsVersionFilters: [DeviceFamilyOsVersionFilter]) {
            self.deviceFamilyOsVersionFilters = deviceFamilyOsVersionFilters
        }

        private enum CodingKeys: String, CodingKey {
            case deviceFamilyOsVersionFilters
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var betaGroup: BetaGroup

        public init(betaGroup: BetaGroup) {
            self.betaGroup = betaGroup
        }

        private enum CodingKeys: String, CodingKey {
            case betaGroup
        }
    }
}

extension BetaRecruitmentCriterionCreateRequest.DataValue.Relationships {
    public struct BetaGroup: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension BetaRecruitmentCriterionCreateRequest.DataValue.Relationships.BetaGroup {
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

extension BetaRecruitmentCriterionCreateRequest.DataValue.Relationships.BetaGroup.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaGroups
    }
}
