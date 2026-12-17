import Foundation

public struct EndUserLicenseAgreementCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension EndUserLicenseAgreementCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .endUserLicenseAgreements

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .endUserLicenseAgreements,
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

extension EndUserLicenseAgreementCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case endUserLicenseAgreements
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var agreementText: String

        public init(agreementText: String) {
            self.agreementText = agreementText
        }

        private enum CodingKeys: String, CodingKey {
            case agreementText
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var app: App

        public var territories: Territories

        public init(
            app: App,
            territories: Territories
        ) {
            self.app = app
            self.territories = territories
        }

        private enum CodingKeys: String, CodingKey {
            case app
            case territories
        }
    }
}

extension EndUserLicenseAgreementCreateRequest.DataValue.Relationships {
    public struct App: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct Territories: Hashable, Codable, Sendable {
        public var data: [DataValue]

        public init(data: [DataValue]) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension EndUserLicenseAgreementCreateRequest.DataValue.Relationships.App {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .apps

        public var id: String

        public init(
            type: `Type` = .apps,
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

extension EndUserLicenseAgreementCreateRequest.DataValue.Relationships.App.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}

extension EndUserLicenseAgreementCreateRequest.DataValue.Relationships.Territories {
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

extension EndUserLicenseAgreementCreateRequest.DataValue.Relationships.Territories.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case territories
    }
}
