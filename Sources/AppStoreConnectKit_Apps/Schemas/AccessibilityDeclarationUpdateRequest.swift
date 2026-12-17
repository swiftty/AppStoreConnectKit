import Foundation

public struct AccessibilityDeclarationUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AccessibilityDeclarationUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .accessibilityDeclarations

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .accessibilityDeclarations,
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

extension AccessibilityDeclarationUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case accessibilityDeclarations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var publish: Bool?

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
            publish: Bool? = nil,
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
            self.publish = publish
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
            case publish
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
}
