public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerStorageStats: Hashable, Sendable, JSON.Coded {
        public var readCountNormalized: Int64?
        public var readSizeBytes: Int64?
        public var writeCountNormalized: Int64?
        public var writeSizeBytes: Int64?

        public init(readCountNormalized: Int64? = nil, readSizeBytes: Int64? = nil, writeCountNormalized: Int64? = nil, writeSizeBytes: Int64? = nil) {
            self.readCountNormalized = readCountNormalized
            self.readSizeBytes = readSizeBytes
            self.writeCountNormalized = writeCountNormalized
            self.writeSizeBytes = writeSizeBytes
        }
    }
}
