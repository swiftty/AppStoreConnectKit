import Foundation
import AppStoreConnectKit_Core

public struct BetaRecruitmentCriterion: Hashable, Codable, Sendable {
    public var type: `Type` = .betaRecruitmentCriteria

    public var id: String

    public var attributes: Attributes?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .betaRecruitmentCriteria,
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

extension BetaRecruitmentCriterion {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaRecruitmentCriteria
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var lastModifiedDate: String?

        public var deviceFamilyOsVersionFilters: [DeviceFamilyOsVersionFilter]?

        public init(
            lastModifiedDate: String? = nil,
            deviceFamilyOsVersionFilters: [DeviceFamilyOsVersionFilter]? = nil
        ) {
            self.lastModifiedDate = lastModifiedDate
            self.deviceFamilyOsVersionFilters = deviceFamilyOsVersionFilters
        }

        private enum CodingKeys: String, CodingKey {
            case lastModifiedDate
            case deviceFamilyOsVersionFilters
        }
    }
}
