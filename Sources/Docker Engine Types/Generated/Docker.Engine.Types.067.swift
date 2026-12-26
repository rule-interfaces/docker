public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerMemoryStats: Hashable, Sendable, JSON.Coded {
        public var usage: UInt64?
        public var maxUsage: UInt64?
        public var stats: [String: UInt64]?
        public var failcnt: UInt64?
        public var limit: UInt64?
        public var commitbytes: UInt64?
        public var commitpeakbytes: UInt64?
        public var privateworkingset: UInt64?

        public init(
            usage: UInt64? = nil,
            maxUsage: UInt64? = nil,
            stats: [String: UInt64]? = nil,
            failcnt: UInt64? = nil,
            limit: UInt64? = nil,
            commitbytes: UInt64? = nil,
            commitpeakbytes: UInt64? = nil,
            privateworkingset: UInt64? = nil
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
