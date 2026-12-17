import Foundation
import AppStoreConnectKit_Core

public struct AppStoreVersionPhasedReleaseUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppStoreVersionPhasedReleaseUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appStoreVersionPhasedReleases

        public var id: String

        public var attributes: Attributes?

        public init(
            type: `Type` = .appStoreVersionPhasedReleases,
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

extension AppStoreVersionPhasedReleaseUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appStoreVersionPhasedReleases
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var phasedReleaseState: PhasedReleaseState?

        public init(phasedReleaseState: PhasedReleaseState? = nil) {
            self.phasedReleaseState = phasedReleaseState
        }

        private enum CodingKeys: String, CodingKey {
            case phasedReleaseState
        }
    }
}
