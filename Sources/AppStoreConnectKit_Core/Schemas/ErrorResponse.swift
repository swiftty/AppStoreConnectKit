import Foundation

public struct ErrorResponse: Error, Hashable, Codable, Sendable {
    public var errors: [Errors]?

    public init(errors: [Errors]? = nil) {
        self.errors = errors
    }

    private enum CodingKeys: String, CodingKey {
        case errors
    }
}

extension ErrorResponse {
    public struct Errors: Hashable, Codable, Sendable {
        public var id: String?

        public var status: String

        public var code: String

        public var title: String

        public var detail: String

        public var source: Source?

        public var links: ErrorLinks?

        public var meta: [String: Data]?

        public init(
            id: String? = nil,
            status: String,
            code: String,
            title: String,
            detail: String,
            source: Source? = nil,
            links: ErrorLinks? = nil,
            meta: [String: Data]? = nil
        ) {
            self.id = id
            self.status = status
            self.code = code
            self.title = title
            self.detail = detail
            self.source = source
            self.links = links
            self.meta = meta
        }

        private enum CodingKeys: String, CodingKey {
            case id
            case status
            case code
            case title
            case detail
            case source
            case links
            case meta
        }
    }
}

extension ErrorResponse.Errors {
    public enum Source: Hashable, Codable, Sendable {
        case errorSourcePointer(ErrorSourcePointer)

        case errorSourceParameter(ErrorSourceParameter)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .errorSourcePointer(try ErrorSourcePointer(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .errorSourceParameter(try ErrorSourceParameter(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .errorSourcePointer(let value):
                try value.encode(to: encoder)
            case .errorSourceParameter(let value):
                try value.encode(to: encoder)
            }
        }
    }
}
