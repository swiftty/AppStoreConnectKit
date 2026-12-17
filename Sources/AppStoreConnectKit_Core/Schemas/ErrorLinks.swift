import Foundation

public struct ErrorLinks: Hashable, Codable, Sendable {
    public var about: URL?

    public var associated: Associated?

    public init(
        about: URL? = nil,
        associated: Associated? = nil
    ) {
        self.about = about
        self.associated = associated
    }

    private enum CodingKeys: String, CodingKey {
        case about
        case associated
    }
}

extension ErrorLinks {
    public enum Associated: Hashable, Codable, Sendable {
        case url(URL)

        case object(Object)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .url(try URL(from: decoder))
                } catch {
                    lastError = error
                }
                do {
                    return .object(try Object(from: decoder))
                } catch {
                    lastError = error
                }
                throw lastError
            }()
        }

        public func encode(to encoder: any Encoder) throws {
            switch self {
            case .url(let value):
                try value.encode(to: encoder)
            case .object(let value):
                try value.encode(to: encoder)
            }
        }
    }
}

extension ErrorLinks.Associated {
    public struct Object: Hashable, Codable, Sendable {
        public var href: URL?

        public var meta: Meta?

        public init(
            href: URL? = nil,
            meta: Meta? = nil
        ) {
            self.href = href
            self.meta = meta
        }

        private enum CodingKeys: String, CodingKey {
            case href
            case meta
        }
    }
}

extension ErrorLinks.Associated.Object {
    public struct Meta: Hashable, Codable, Sendable {
        public var source: String?

        public init(source: String? = nil) {
            self.source = source
        }

        private enum CodingKeys: String, CodingKey {
            case source
        }
    }
}
