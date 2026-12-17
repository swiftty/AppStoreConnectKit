package struct Relation<Value>: Hashable, Sendable {
    package let key: String

    package init(key: String) {
        self.key = key
    }

    package func hash(into hasher: inout Hasher) {
        hasher.combine(key)
    }
}

public struct RelationKey<Group: Hashable, Value: Hashable>: Hashable, Sendable {
    package let relation: Relation<Value>

    package init(_ relation: Relation<Value>) {
        self.relation = relation
    }
}

package struct RelationValues: Hashable {
    private var values: [AnyHashable: AnyHashable] = [:]

    package init() {}

    package subscript<T: Hashable & Sendable>(_ relation: Relation<T>) -> T {
        get { values[relation]?.base as! T }
        set { values[relation] = AnyHashable(newValue) }
    }
}

extension RelationValues: @unchecked Sendable {}
