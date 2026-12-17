import Foundation

public struct AppClipAction: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
    public static var `open`: Self { Self(rawValue: "OPEN") }
    public static var view: Self { Self(rawValue: "VIEW") }
    public static var play: Self { Self(rawValue: "PLAY") }
    public var description: String { return rawValue }
    public var rawValue: String
    public init(rawValue: String) {
        self.rawValue = rawValue
    }
}
