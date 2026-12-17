import Foundation

public struct CiFilesAndFoldersRule: Hashable, Codable, Sendable {
    public var mode: Mode?

    public var matchers: [CiStartConditionFileMatcher]?

    public init(
        mode: Mode? = nil,
        matchers: [CiStartConditionFileMatcher]? = nil
    ) {
        self.mode = mode
        self.matchers = matchers
    }

    private enum CodingKeys: String, CodingKey {
        case mode
        case matchers
    }
}

extension CiFilesAndFoldersRule {
    public struct Mode: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var startIfAnyFileMatches: Self { Self(rawValue: "START_IF_ANY_FILE_MATCHES") }
        public static var doNotStartIfAllFilesMatch: Self { Self(rawValue: "DO_NOT_START_IF_ALL_FILES_MATCH") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}
