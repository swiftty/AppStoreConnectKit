import Foundation
import AppStoreConnectKit_Core

public struct BuildBundleFileSize: Hashable, Codable, Sendable {
    public var type: `Type` = .buildBundleFileSizes

    public var id: String

    public var attributes: Attributes?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .buildBundleFileSizes,
        id: String,
        attributes: Attributes? = nil,
        links: ResourceLinks? = nil
    ) {
        self.type = type
        self.id = id
        self.attributes = attributes
        self.links = links
    }

    private enum CodingKeys: String, CodingKey {
        case type
        case id
        case attributes
        case links
    }
}

extension BuildBundleFileSize {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case buildBundleFileSizes
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var deviceModel: String?

        public var osVersion: String?

        public var downloadBytes: Int?

        public var installBytes: Int?

        public init(
            deviceModel: String? = nil,
            osVersion: String? = nil,
            downloadBytes: Int? = nil,
            installBytes: Int? = nil
        ) {
            self.deviceModel = deviceModel
            self.osVersion = osVersion
            self.downloadBytes = downloadBytes
            self.installBytes = installBytes
        }

        private enum CodingKeys: String, CodingKey {
            case deviceModel
            case osVersion
            case downloadBytes
            case installBytes
        }
    }
}
