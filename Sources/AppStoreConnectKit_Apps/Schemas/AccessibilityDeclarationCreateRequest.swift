import Foundation
import AppStoreConnectKit_Core

public struct AccessibilityDeclarationCreateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AccessibilityDeclarationCreateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .accessibilityDeclarations

        public var attributes: Attributes

        public var relationships: Relationships

        public init(
            type: `Type` = .accessibilityDeclarations,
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

extension AccessibilityDeclarationCreateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case accessibilityDeclarations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var deviceFamily: DeviceFamily

        public var supportsAudioDescriptions: Bool?

        public var supportsCaptions: Bool?

        public var supportsDarkInterface: Bool?

        public var supportsDifferentiateWithoutColorAlone: Bool?

        public var supportsLargerText: Bool?

        public var supportsReducedMotion: Bool?

        public var supportsSufficientContrast: Bool?

        public var supportsVoiceControl: Bool?

        public var supportsVoiceover: Bool?

        public init(
            deviceFamily: DeviceFamily,
            supportsAudioDescriptions: Bool? = nil,
            supportsCaptions: Bool? = nil,
            supportsDarkInterface: Bool? = nil,
            supportsDifferentiateWithoutColorAlone: Bool? = nil,
            supportsLargerText: Bool? = nil,
            supportsReducedMotion: Bool? = nil,
            supportsSufficientContrast: Bool? = nil,
            supportsVoiceControl: Bool? = nil,
            supportsVoiceover: Bool? = nil
        ) {
            self.deviceFamily = deviceFamily
            self.supportsAudioDescriptions = supportsAudioDescriptions
            self.supportsCaptions = supportsCaptions
            self.supportsDarkInterface = supportsDarkInterface
            self.supportsDifferentiateWithoutColorAlone = supportsDifferentiateWithoutColorAlone
            self.supportsLargerText = supportsLargerText
            self.supportsReducedMotion = supportsReducedMotion
            self.supportsSufficientContrast = supportsSufficientContrast
            self.supportsVoiceControl = supportsVoiceControl
            self.supportsVoiceover = supportsVoiceover
        }

        private enum CodingKeys: String, CodingKey {
            case deviceFamily
            case supportsAudioDescriptions
            case supportsCaptions
            case supportsDarkInterface
            case supportsDifferentiateWithoutColorAlone
            case supportsLargerText
            case supportsReducedMotion
            case supportsSufficientContrast
            case supportsVoiceControl
            case supportsVoiceover
        }
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var app: App

        public init(app: App) {
            self.app = app
        }

        private enum CodingKeys: String, CodingKey {
            case app
        }
    }
}

extension AccessibilityDeclarationCreateRequest.DataValue.Relationships {
    public struct App: Hashable, Codable, Sendable {
        public var data: DataValue

        public init(data: DataValue) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension AccessibilityDeclarationCreateRequest.DataValue.Relationships.App {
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

extension AccessibilityDeclarationCreateRequest.DataValue.Relationships.App.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case apps
    }
}
