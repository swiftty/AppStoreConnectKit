import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import AppStoreConnectKit_Core

public struct Cursor<E: Endpoint>: Endpoint {
    public typealias Parameters = Never
    public typealias Response = E.Response

    public var path: String { url.path }

    private let url: URL

    public init(url: URL) {
        self.url = url
    }

    public init?(url: URL?) {
        guard let url = url else { return nil }
        self.url = url
    }

    public func request(with baseURL: URL) throws -> URLRequest? {
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "GET"
        return urlRequest
    }

    public static func response(from data: Data, urlResponse: HTTPURLResponse) throws -> E.Response {
        try E.response(from: data, urlResponse: urlResponse)
    }
}

extension Cursor {
    /// Creates a cursor that follows `link`, e.g. `response.links.next`.
    public init(link: Link) {
        self.init(url: link.url)
    }

    /// Creates a cursor that follows `link`, if the link is present.
    public init?(link: Link?) {
        guard let link else { return nil }
        self.init(url: link.url)
    }
}

extension Endpoint {
    /// A cursor that continues this endpoint from `link`, e.g.
    /// `endpoint.cursor(response.links.next)`.
    public func cursor(_ link: Link) -> Cursor<Self> {
        Cursor<Self>(url: link.url)
    }

    /// A cursor that continues this endpoint from `link`, e.g.
    /// `endpoint.cursor(response.links.next)`.
    @_disfavoredOverload
    public func cursor(_ link: Link?) -> Cursor<Self>? {
        link.map { Cursor<Self>(url: $0.url) }
    }
}

extension Link {
    /// A cursor that requests this link as `type`.
    public func cursor<E: Endpoint>(for type: E.Type) -> Cursor<E> {
        Cursor(url: url)
    }
}
