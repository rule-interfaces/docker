public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerBlkioStatEntry: Hashable, Sendable, JSON.Coded {
        public var major: UInt64?
        public var minor: UInt64?
        public var op: String?
        public var value: UInt64?

        public init(major: UInt64? = nil, minor: UInt64? = nil, op: String? = nil, value: UInt64? = nil) {
            self.major = major
            self.minor = minor
            self.op = op
            self.value = value
        }
    }
}
