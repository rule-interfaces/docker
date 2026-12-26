public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerPidsStats: Hashable, Sendable, JSON.Coded {
        public var current: UInt64?
        public var limit: UInt64?

        public init(current: UInt64? = nil, limit: UInt64? = nil) {
            self.current = current
            self.limit = limit
        }
    }
}
