public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerPidsStats: Hashable, Sendable, JSON.Coded {
        public var current: Int64?
        public var limit: Int64?

        public init(current: Int64? = nil, limit: Int64? = nil) {
            self.current = current
            self.limit = limit
        }
    }
}
