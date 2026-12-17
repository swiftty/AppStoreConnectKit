import Foundation

public struct AlternativeDistributionDomainCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AlternativeDistributionDomainCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .alternativeDistributionDomains

        public var attributes: Attributes

        public init(
            type: `Type` = .alternativeDistributionDomains,
            attributes: Attributes
        ) {
            self.type = type
            self.attributes = attributes
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case attributes
        }
    }
}

extension AlternativeDistributionDomainCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case alternativeDistributionDomains
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var domain: String

        public var referenceName: String

        public init(
            domain: String,
            referenceName: String
        ) {
            self.domain = domain
            self.referenceName = referenceName
        }

        private enum CodingKeys: String, CodingKey {
            case domain
            case referenceName
        }
    }
}
