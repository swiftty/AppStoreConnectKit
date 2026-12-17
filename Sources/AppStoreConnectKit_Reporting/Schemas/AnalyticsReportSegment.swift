import Foundation
import AppStoreConnectKit_Core

public struct AnalyticsReportSegment: Hashable, Codable, Sendable {
    public var type: `Type` = .analyticsReportSegments

    public var id: String

    public var attributes: Attributes?

    public var links: ResourceLinks?

    public init(
        type: `Type` = .analyticsReportSegments,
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

extension AnalyticsReportSegment {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case analyticsReportSegments
    }

    public struct Attributes: Hashable, Codable, Sendable {
        public var checksum: String?

        public var sizeInBytes: Int?

        public var url: URL?

        public init(
            checksum: String? = nil,
            sizeInBytes: Int? = nil,
            url: URL? = nil
        ) {
            self.checksum = checksum
            self.sizeInBytes = sizeInBytes
            self.url = url
        }

        private enum CodingKeys: String, CodingKey {
            case checksum
            case sizeInBytes
            case url
        }
    }
}
