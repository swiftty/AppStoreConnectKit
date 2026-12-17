import Foundation

public struct BetaLicenseAgreementUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension BetaLicenseAgreementUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .betaLicenseAgreements

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .betaLicenseAgreements,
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

extension BetaLicenseAgreementUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaLicenseAgreements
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
}
