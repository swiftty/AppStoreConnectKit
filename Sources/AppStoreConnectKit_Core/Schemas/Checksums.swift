import Foundation

public struct Checksums: Hashable, Codable, Sendable {
    public var file: File?

    public var composite: Composite?

    public init(
        file: File? = nil,
        composite: Composite? = nil
    ) {
        self.file = file
        self.composite = composite
    }

    private enum CodingKeys: String, CodingKey {
        case file
        case composite
    }
}

extension Checksums {
    public struct File: Hashable, Codable, Sendable {
        public var hash: String?

        public var algorithm: ChecksumAlgorithm?

        public init(
            hash: String? = nil,
            algorithm: ChecksumAlgorithm? = nil
        ) {
            self.hash = hash
            self.algorithm = algorithm
        }

        private enum CodingKeys: String, CodingKey {
            case hash
            case algorithm
        }
    }

    public struct Composite: Hashable, Codable, Sendable {
        public var hash: String?

        public var algorithm: Algorithm?

        public init(
            hash: String? = nil,
            algorithm: Algorithm? = nil
        ) {
            self.hash = hash
            self.algorithm = algorithm
        }

        private enum CodingKeys: String, CodingKey {
            case hash
            case algorithm
        }
    }
}

extension Checksums.Composite {
    public enum Algorithm: String, Hashable, Codable, Sendable {
        case md5 = "MD5"
    }
}
