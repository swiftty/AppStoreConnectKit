public struct Relation<Value>: Hashable, Sendable {
    public let key: String
    public init(key: String) {
        self.key = key
    }
    public func hash(into hasher: inout Hasher) {
        hasher.combine(key)
    }
}
public struct RelationKey<Group: Hashable, Value: Hashable>: Hashable, Sendable {
    public let relation: Relation<Value>
    public init(_ relation: Relation<Value>) {
        self.relation = relation
    }
}
public struct RelationValues: Hashable {
    private var values: [AnyHashable: AnyHashable] = [:]
    public init() {}
    public subscript<T: Hashable & Sendable>(_ relation: Relation<T>) -> T {
        get { values[relation]?.base as! T }
        set { values[relation] = AnyHashable(newValue) }
    }
}
extension RelationValues: @unchecked Sendable {
}
