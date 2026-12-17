import Foundation

public struct ErrorLinks: Hashable, Codable, Sendable {
    public var about: Link?

    public var associated: Associated?

    public init(
        about: Link? = nil,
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
        case link(Link)

        case object(Object)

        public init(from decoder: any Decoder) throws {
            self = try {
                var lastError: any Error!
                do {
                    return .link(try Link(from: decoder))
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
            case .link(let value):
                try value.encode(to: encoder)
            case .object(let value):
                try value.encode(to: encoder)
            }
        }
    }
}

extension ErrorLinks.Associated {
    public struct Object: Hashable, Codable, Sendable {
        public var href: Link?

        public var meta: Meta?

        public init(
            href: Link? = nil,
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
