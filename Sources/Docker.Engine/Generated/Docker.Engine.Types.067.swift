public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerMemoryStats: Hashable, Sendable, JSON.Coded {
        public var usage: Int64?
        public var maxUsage: Int64?
        public var stats: [String: Int64]?
        public var failcnt: Int64?
        public var limit: Int64?
        public var commitbytes: Int64?
        public var commitpeakbytes: Int64?
        public var privateworkingset: Int64?

        public init(
            usage: Int64? = nil,
            maxUsage: Int64? = nil,
            stats: [String: Int64]? = nil,
            failcnt: Int64? = nil,
            limit: Int64? = nil,
            commitbytes: Int64? = nil,
            commitpeakbytes: Int64? = nil,
            privateworkingset: Int64? = nil
        ) {
            self.usage = usage
            self.maxUsage = maxUsage
            self.stats = stats
            self.failcnt = failcnt
            self.limit = limit
            self.commitbytes = commitbytes
            self.commitpeakbytes = commitpeakbytes
            self.privateworkingset = privateworkingset
        }
    }
}
