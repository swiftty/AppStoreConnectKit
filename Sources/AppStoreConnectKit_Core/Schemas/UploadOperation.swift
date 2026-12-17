import Foundation

public struct UploadOperation: Hashable, Codable, Sendable {
    public var method: String?

    public var url: String?

    public var length: Int?

    public var offset: Int?

    public var requestHeaders: [HttpHeader]?

    public init(
        method: String? = nil,
        url: String? = nil,
        length: Int? = nil,
        offset: Int? = nil,
        requestHeaders: [HttpHeader]? = nil
    ) {
        self.method = method
        self.url = url
        self.length = length
        self.offset = offset
        self.requestHeaders = requestHeaders
    }

    private enum CodingKeys: String, CodingKey {
        case method
        case url
        case length
        case offset
        case requestHeaders
    }
}
