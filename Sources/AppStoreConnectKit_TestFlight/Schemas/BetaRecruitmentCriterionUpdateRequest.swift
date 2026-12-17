import Foundation
import AppStoreConnectKit_Core

public struct BetaRecruitmentCriterionUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension BetaRecruitmentCriterionUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .betaRecruitmentCriteria

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .betaRecruitmentCriteria,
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

extension BetaRecruitmentCriterionUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaRecruitmentCriteria
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var deviceFamilyOsVersionFilters: [DeviceFamilyOsVersionFilter]?

        public init(deviceFamilyOsVersionFilters: [DeviceFamilyOsVersionFilter]? = nil) {
            self.deviceFamilyOsVersionFilters = deviceFamilyOsVersionFilters
        }

        private enum CodingKeys: String, CodingKey {
            case deviceFamilyOsVersionFilters
        }
    }
}
