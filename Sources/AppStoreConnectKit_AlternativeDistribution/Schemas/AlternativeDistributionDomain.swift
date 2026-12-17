import Foundation
import AppStoreConnectKit_Core

public struct AlternativeDistributionDomain: Hashable, Codable, Sendable {
    public var type: `Type` = .alternativeDistributionDomains

    public var id: String

    public var attributes: Attributes?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .alternativeDistributionDomains,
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

extension AlternativeDistributionDomain {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case alternativeDistributionDomains
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var domain: String?

        public var referenceName: String?

        public var createdDate: String?

        public init(
            domain: String? = nil,
            referenceName: String? = nil,
            createdDate: String? = nil
        ) {
            self.domain = domain
            self.referenceName = referenceName
            self.createdDate = createdDate
        }

        private enum CodingKeys: String, CodingKey {
            case domain
            case referenceName
            case createdDate
        }
    }
}
