import Foundation
import AppStoreConnectKit_Core

public struct ReviewSubmissionUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension ReviewSubmissionUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .reviewSubmissions

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .reviewSubmissions,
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

extension ReviewSubmissionUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case reviewSubmissions
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var platform: Platform?

        public var submitted: Bool?

        public var canceled: Bool?

        public init(
            platform: Platform? = nil,
            submitted: Bool? = nil,
            canceled: Bool? = nil
        ) {
            self.platform = platform
            self.submitted = submitted
            self.canceled = canceled
        }

        private enum CodingKeys: String, CodingKey {
            case platform
            case submitted
            case canceled
        }
    }
}
