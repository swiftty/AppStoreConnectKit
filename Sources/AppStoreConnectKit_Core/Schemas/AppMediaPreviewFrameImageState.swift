import Foundation

public struct AppMediaPreviewFrameImageState: Hashable, Codable, Sendable {
    public var errors: [AppMediaStateError]?

    public var warnings: [AppMediaStateError]?

    public var state: State?

    public init(
        errors: [AppMediaStateError]? = nil,
        warnings: [AppMediaStateError]? = nil,
        state: State? = nil
    ) {
        self.errors = errors
        self.warnings = warnings
        self.state = state
    }

    private enum CodingKeys: String, CodingKey {
        case errors
        case warnings
        case state
    }
}

extension AppMediaPreviewFrameImageState {
    public struct State: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var processing: Self { Self(rawValue: "PROCESSING") }
        public static var complete: Self { Self(rawValue: "COMPLETE") }
        public static var failed: Self { Self(rawValue: "FAILED") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}
