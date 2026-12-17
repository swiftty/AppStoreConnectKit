import Foundation

public struct AppInfoUpdateRequest: Hashable, Codable, Sendable {
    public var data: DataValue

    public init(data: DataValue) {
        self.data = data
    }

    private enum CodingKeys: String, CodingKey {
        case data
    }
}

extension AppInfoUpdateRequest {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appInfos

        public var id: String

        public var relationships: Relationships?

        public init(
            type: `Type` = .appInfos,
            id: String,
            relationships: Relationships? = nil
        ) {
            self.type = type
            self.id = id
            self.relationships = relationships
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
            case relationships
        }
    }
}

extension AppInfoUpdateRequest.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appInfos
    }

    public struct Relationships: Hashable, Codable, Sendable {
        public var primaryCategory: PrimaryCategory?

        public var primarySubcategoryOne: PrimarySubcategoryOne?

        public var primarySubcategoryTwo: PrimarySubcategoryTwo?

        public var secondaryCategory: SecondaryCategory?

        public var secondarySubcategoryOne: SecondarySubcategoryOne?

        public var secondarySubcategoryTwo: SecondarySubcategoryTwo?

        public init(
            primaryCategory: PrimaryCategory? = nil,
            primarySubcategoryOne: PrimarySubcategoryOne? = nil,
            primarySubcategoryTwo: PrimarySubcategoryTwo? = nil,
            secondaryCategory: SecondaryCategory? = nil,
            secondarySubcategoryOne: SecondarySubcategoryOne? = nil,
            secondarySubcategoryTwo: SecondarySubcategoryTwo? = nil
        ) {
            self.primaryCategory = primaryCategory
            self.primarySubcategoryOne = primarySubcategoryOne
            self.primarySubcategoryTwo = primarySubcategoryTwo
            self.secondaryCategory = secondaryCategory
            self.secondarySubcategoryOne = secondarySubcategoryOne
            self.secondarySubcategoryTwo = secondarySubcategoryTwo
        }

        private enum CodingKeys: String, CodingKey {
            case primaryCategory
            case primarySubcategoryOne
            case primarySubcategoryTwo
            case secondaryCategory
            case secondarySubcategoryOne
            case secondarySubcategoryTwo
        }
    }
}

extension AppInfoUpdateRequest.DataValue.Relationships {
    public struct PrimaryCategory: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct PrimarySubcategoryOne: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct PrimarySubcategoryTwo: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct SecondaryCategory: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct SecondarySubcategoryOne: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }

    public struct SecondarySubcategoryTwo: Hashable, Codable, Sendable {
        public var data: DataValue?

        public init(data: DataValue? = nil) {
            self.data = data
        }

        private enum CodingKeys: String, CodingKey {
            case data
        }
    }
}

extension AppInfoUpdateRequest.DataValue.Relationships.PrimaryCategory {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appCategories

        public var id: String

        public init(
            type: `Type` = .appCategories,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension AppInfoUpdateRequest.DataValue.Relationships.PrimaryCategory.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCategories
    }
}

extension AppInfoUpdateRequest.DataValue.Relationships.PrimarySubcategoryOne {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appCategories

        public var id: String

        public init(
            type: `Type` = .appCategories,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension AppInfoUpdateRequest.DataValue.Relationships.PrimarySubcategoryOne.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCategories
    }
}

extension AppInfoUpdateRequest.DataValue.Relationships.PrimarySubcategoryTwo {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appCategories

        public var id: String

        public init(
            type: `Type` = .appCategories,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension AppInfoUpdateRequest.DataValue.Relationships.PrimarySubcategoryTwo.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCategories
    }
}

extension AppInfoUpdateRequest.DataValue.Relationships.SecondaryCategory {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appCategories

        public var id: String

        public init(
            type: `Type` = .appCategories,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension AppInfoUpdateRequest.DataValue.Relationships.SecondaryCategory.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCategories
    }
}

extension AppInfoUpdateRequest.DataValue.Relationships.SecondarySubcategoryOne {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appCategories

        public var id: String

        public init(
            type: `Type` = .appCategories,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension AppInfoUpdateRequest.DataValue.Relationships.SecondarySubcategoryOne.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCategories
    }
}

extension AppInfoUpdateRequest.DataValue.Relationships.SecondarySubcategoryTwo {
    public struct DataValue: Hashable, Codable, Sendable {
        public var type: `Type` = .appCategories

        public var id: String

        public init(
            type: `Type` = .appCategories,
            id: String
        ) {
            self.type = type
            self.id = id
        }

        private enum CodingKeys: String, CodingKey {
            case type
            case id
        }
    }
}

extension AppInfoUpdateRequest.DataValue.Relationships.SecondarySubcategoryTwo.DataValue {
    public enum `Type`: String, Hashable, Codable, Sendable {
        case appCategories
    }
}
