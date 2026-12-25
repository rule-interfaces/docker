import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Limit: Hashable, Sendable, JSON.Coded {
        @Named("NanoCPUs")
        public var nanoCPUs: Int64?
        @Named("MemoryBytes")
        public var memoryBytes: Int64?
        @Named("Pids")
        public var pids: Int64?

        public init(nanoCPUs: Int64? = nil, memoryBytes: Int64? = nil, pids: Int64? = nil) {
            self.nanoCPUs = nanoCPUs
            self.memoryBytes = memoryBytes
            self.pids = pids
        }
    }
}
