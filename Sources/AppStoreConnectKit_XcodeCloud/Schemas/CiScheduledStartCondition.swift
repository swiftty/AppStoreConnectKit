import Foundation

public struct CiScheduledStartCondition: Hashable, Codable, Sendable {
    public var source: CiBranchPatterns?

    public var schedule: Schedule?

    public init(
        source: CiBranchPatterns? = nil,
        schedule: Schedule? = nil
    ) {
        self.source = source
        self.schedule = schedule
    }

    private enum CodingKeys: String, CodingKey {
        case source
        case schedule
    }
}

extension CiScheduledStartCondition {
    public struct Schedule: Hashable, Codable, Sendable {
        public var frequency: Frequency?

        public var days: [Days]?

        public var hour: Int?

        public var minute: Int?

        public var timezone: String?

        public init(
            frequency: Frequency? = nil,
            days: [Days]? = nil,
            hour: Int? = nil,
            minute: Int? = nil,
            timezone: String? = nil
        ) {
            self.frequency = frequency
            self.days = days
            self.hour = hour
            self.minute = minute
            self.timezone = timezone
        }

        private enum CodingKeys: String, CodingKey {
            case frequency
            case days
            case hour
            case minute
            case timezone
        }
    }
}

extension CiScheduledStartCondition.Schedule {
    public struct Frequency: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var weekly: Self { Self(rawValue: "WEEKLY") }
        public static var daily: Self { Self(rawValue: "DAILY") }
        public static var hourly: Self { Self(rawValue: "HOURLY") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }

    public struct Days: Hashable, Codable, RawRepresentable, CustomStringConvertible, Sendable {
        public static var sunday: Self { Self(rawValue: "SUNDAY") }
        public static var monday: Self { Self(rawValue: "MONDAY") }
        public static var tuesday: Self { Self(rawValue: "TUESDAY") }
        public static var wednesday: Self { Self(rawValue: "WEDNESDAY") }
        public static var thursday: Self { Self(rawValue: "THURSDAY") }
        public static var friday: Self { Self(rawValue: "FRIDAY") }
        public static var saturday: Self { Self(rawValue: "SATURDAY") }
        public var description: String { return rawValue }
        public var rawValue: String
        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}
