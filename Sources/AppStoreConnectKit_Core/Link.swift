import Foundation

public struct Link: Hashable, Codable, Sendable, CustomStringConvertible {
    /// The URL the link refers to.
    public var url: URL

    public init(url: URL) {
        self.url = url
    }

    /// Creates a link from its URI reference, e.g. `/v1/apps`.
    public init?(string: String) {
        guard let url = URL(string: string) else { return nil }
        self.url = url
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.singleValueContainer()
        let string = try container.decode(String.self)
        guard let url = URL(string: string) else {
            throw DecodingError.dataCorruptedError(
                in: container,
                debugDescription: "Invalid URL: \(string)"
            )
        }
        self.url = url
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode(url.absoluteString)
    }

    public var description: String {
        url.absoluteString
    }
}
