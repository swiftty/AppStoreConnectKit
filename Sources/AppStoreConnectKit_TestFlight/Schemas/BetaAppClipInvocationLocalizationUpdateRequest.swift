import Foundation

public struct BetaAppClipInvocationLocalizationUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension BetaAppClipInvocationLocalizationUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .betaAppClipInvocationLocalizations

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .betaAppClipInvocationLocalizations,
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

extension BetaAppClipInvocationLocalizationUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case betaAppClipInvocationLocalizations
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var title: String?

        public init(title: String? = nil) {
            self.title = title
        }

        private enum CodingKeys: String, CodingKey {
            case title
        }
    }
}
