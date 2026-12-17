import Foundation

public struct DeliveryFileUploadOperation: Hashable, Codable, Sendable {
    public var method: String?

    public var url: String?

    public var length: Int?

    public var offset: Int?

    public var requestHeaders: [HttpHeader]?

    public var expiration: String?

    public var partNumber: Int?

    public var entityTag: String?

    public init(
        method: String? = nil,
        url: String? = nil,
        length: Int? = nil,
        offset: Int? = nil,
        requestHeaders: [HttpHeader]? = nil,
        expiration: String? = nil,
        partNumber: Int? = nil,
        entityTag: String? = nil
    ) {
        self.method = method
        self.url = url
        self.length = length
        self.offset = offset
        self.requestHeaders = requestHeaders
        self.expiration = expiration
        self.partNumber = partNumber
        self.entityTag = entityTag
    }

    private enum CodingKeys: String, CodingKey {
        case method
        case url
        case length
        case offset
        case requestHeaders
        case expiration
        case partNumber
        case entityTag
    }
}
