import Foundation
import AppStoreConnectKit_Core

public struct BuildUploadsResponse: Hashable, Codable, Sendable {
    public var data: [BuildUpload]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [BuildUpload],
        included: [Included]? = nil,
        links: PagedDocumentLinks,
        meta: PagingInformation? = nil
    ) {
        self.data = data
        self.included = included
        self.links = links
        self.meta = meta
    }

    private enum CodingKeys: String, CodingKey {
        case data
        case included
        case links
        case meta
    }
}

extension BuildUploadsResponse {
    public enum Included: Hashable, Codable, Sendable {
        case buildUploadFile(BuildUploadFile)

        case build(Build)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .buildUploadFile(try BuildUploadFile(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .build(try Build(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .buildUploadFile(let value):
                try value.encode(to: encoder)
            case .build(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
