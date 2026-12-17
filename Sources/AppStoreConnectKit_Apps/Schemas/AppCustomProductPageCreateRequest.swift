import Foundation

public struct AppCustomProductPageCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public var included: [Included]?

    public init(
        data: DataValue,
        included: [Included]? = nil
    ) {
        self.data = data
        self.included = included
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case included
    }
}

extension AppCustomProductPageCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appCustomProductPages

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .appCustomProductPages,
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

    public enum Included: Hashable, Codable, Sendable {
        case appCustomProductPageLocalizationInlineCreate(AppCustomProductPageLocalizationInlineCreate)

        case appCustomProductPageVersionInlineCreate(AppCustomProductPageVersionInlineCreate)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .appCustomProductPageLocalizationInlineCreate(try AppCustomProductPageLocalizationInlineCreate(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .appCustomProductPageVersionInlineCreate(try AppCustomProductPageVersionInlineCreate(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .appCustomProductPageLocalizationInlineCreate(let value):
                try value.encode(to: encoder)
            case .appCustomProductPageVersionInlineCreate(let value):
                try value.encode(to: encoder)
            }
        }
    }
}

extension AppCustomProductPageCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCustomProductPages
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var name: String

        public init(name: String) {
            self.name = name
        }

        private enum CodingKeys: String, CodingKey {
            case name
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var app: App

        public var appCustomProductPageVersions: AppCustomProductPageVersions?

        public var appStoreVersionTemplate: AppStoreVersionTemplate?

        public var customProductPageTemplate: CustomProductPageTemplate?

        public init(
            app: App,
            appCustomProductPageVersions: AppCustomProductPageVersions? = nil,
            appStoreVersionTemplate: AppStoreVersionTemplate? = nil,
            customProductPageTemplate: CustomProductPageTemplate? = nil
        ) {
            self.app = app
            self.appCustomProductPageVersions = appCustomProductPageVersions
            self.appStoreVersionTemplate = appStoreVersionTemplate
            self.customProductPageTemplate = customProductPageTemplate
        }

        private enum CodingKeys: String, CodingKey {
            case app
            case appCustomProductPageVersions
            case appStoreVersionTemplate
            case customProductPageTemplate
        }
    }
}

extension AppCustomProductPageCreateRequest.DataValue.Relationships {
    public struct App: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct AppCustomProductPageVersions: Hashable, Codable, Sendable {
        public var data: [DataValue]?

        public init(data: [DataValue]? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct AppStoreVersionTemplate: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct CustomProductPageTemplate: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension AppCustomProductPageCreateRequest.DataValue.Relationships.App {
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

extension AppCustomProductPageCreateRequest.DataValue.Relationships.App.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}

extension AppCustomProductPageCreateRequest.DataValue.Relationships.AppCustomProductPageVersions {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appCustomProductPageVersions

        public var id: String

        public init(
            type: `Type` = .appCustomProductPageVersions,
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

extension AppCustomProductPageCreateRequest.DataValue.Relationships.AppCustomProductPageVersions.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCustomProductPageVersions
    }
}

extension AppCustomProductPageCreateRequest.DataValue.Relationships.AppStoreVersionTemplate {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appStoreVersions

        public var id: String

        public init(
            type: `Type` = .appStoreVersions,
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

extension AppCustomProductPageCreateRequest.DataValue.Relationships.AppStoreVersionTemplate.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersions
    }
}

extension AppCustomProductPageCreateRequest.DataValue.Relationships.CustomProductPageTemplate {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appCustomProductPages

        public var id: String

        public init(
            type: `Type` = .appCustomProductPages,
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

extension AppCustomProductPageCreateRequest.DataValue.Relationships.CustomProductPageTemplate.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCustomProductPages
    }
}
