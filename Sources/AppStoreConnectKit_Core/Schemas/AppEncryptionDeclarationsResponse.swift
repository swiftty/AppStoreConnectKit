import Foundation

public struct AppEncryptionDeclarationsResponse: Hashable, Codable, Sendable {
    public var data: [AppEncryptionDeclaration]

    public var included: [Included]?

    public var links: PagedDocumentLinks

    public var meta: PagingInformation?

    public init(
        data: [AppEncryptionDeclaration],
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

extension AppEncryptionDeclarationsResponse {
    public enum Included: Hashable, Codable, Sendable {
        case appEncryptionDeclarationDocument(AppEncryptionDeclarationDocument)

        case app(App)

        case build(Build)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .appEncryptionDeclarationDocument(try AppEncryptionDeclarationDocument(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .app(try App(from: decoder))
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
            case .appEncryptionDeclarationDocument(let value):
                try value.encode(to: encoder)
            case .app(let value):
                try value.encode(to: encoder)
            case .build(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
