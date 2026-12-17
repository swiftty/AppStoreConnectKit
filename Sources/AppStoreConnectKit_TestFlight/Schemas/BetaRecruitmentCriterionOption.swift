import Foundation
import AppStoreConnectKit_Core

public struct BetaRecruitmentCriterionOption: Hashable, Codable, Sendable {
    public var type: `Type` = .betaRecruitmentCriterionOptions

    public var id: String

    public var attributes: Attributes?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .betaRecruitmentCriterionOptions,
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

extension BetaRecruitmentCriterionOption {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaRecruitmentCriterionOptions
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var deviceFamilyOsVersions: [DeviceFamilyOsVersions]?

        public init(deviceFamilyOsVersions: [DeviceFamilyOsVersions]? = nil) {
            self.deviceFamilyOsVersions = deviceFamilyOsVersions
        }

        private enum CodingKeys: String, CodingKey {
            case deviceFamilyOsVersions
        }
    }
}

extension BetaRecruitmentCriterionOption.Attributes {
    public struct DeviceFamilyOsVersions: Hashable, Codable, Sendable {
        public var deviceFamily: DeviceFamily?

        public var osVersions: [String]?

        public init(
            deviceFamily: DeviceFamily? = nil,
            osVersions: [String]? = nil
        ) {
            self.deviceFamily = deviceFamily
            self.osVersions = osVersions
        }

        private enum CodingKeys: String, CodingKey {
            case deviceFamily
            case osVersions
        }
    }
}
