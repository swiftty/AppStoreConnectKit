import Foundation

public struct EndUserLicenseAgreementUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension EndUserLicenseAgreementUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .endUserLicenseAgreements

        public var id: String

        public var attributes: Attributes?

        public var relationships: Relationships?

        public init(
            type: `Type` = .endUserLicenseAgreements,
            id: String,
            attributes: Attributes? = nil,
            relationships: Relationships? = nil
        ) {
            self.type = type
            self.id = id
            self.attributes = attributes
            self.relationships = relationships
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
            case attributes
            case relationships
        }
    }
}

extension EndUserLicenseAgreementUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case endUserLicenseAgreements
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var agreementText: String?

        public init(agreementText: String? = nil) {
            self.agreementText = agreementText
        }

        private enum CodingKeys: String, CodingKey {
            case agreementText
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var territories: Territories?

        public init(territories: Territories? = nil) {
            self.territories = territories
        }

        private enum CodingKeys: String, CodingKey {
            case territories
        }
    }
}

extension EndUserLicenseAgreementUpdateRequest.DataValue.Relationships {
    public struct Territories: Hashable, Codable, Sendable {
        public var data: [DataValue]?

        public init(data: [DataValue]? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension EndUserLicenseAgreementUpdateRequest.DataValue.Relationships.Territories {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .territories

        public var id: String

        public init(
            type: `Type` = .territories,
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

extension EndUserLicenseAgreementUpdateRequest.DataValue.Relationships.Territories.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case territories
    }
}
