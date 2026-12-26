import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Limit: Hashable, Sendable, JSON.Coded {
        @Named("NanoCPUs")
        public var nanoCpus: Int64?
        @Named("MemoryBytes")
        public var memoryBytes: Int64?
        @Named("Pids")
        public var pids: Int64?

        public init(nanoCpus: Int64? = nil, memoryBytes: Int64? = nil, pids: Int64? = nil) {
            self.nanoCpus = nanoCpus
            self.memoryBytes = memoryBytes
            self.pids = pids
        }
    }
}
