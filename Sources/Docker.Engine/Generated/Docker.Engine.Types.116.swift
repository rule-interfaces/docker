public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerBlkioStatEntry: Hashable, Sendable, JSON.Coded {
        public var major: Int64?
        public var minor: Int64?
        public var op: String?
        public var value: Int64?

        public init(major: Int64? = nil, minor: Int64? = nil, op: String? = nil, value: Int64? = nil) {
            self.major = major
            self.minor = minor
            self.op = op
            self.value = value
        }
    }
}
