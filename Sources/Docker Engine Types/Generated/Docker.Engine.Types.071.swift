public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerStorageStats: Hashable, Sendable, JSON.Coded {
        public var readCountNormalized: UInt64?
        public var readSizeBytes: UInt64?
        public var writeCountNormalized: UInt64?
        public var writeSizeBytes: UInt64?

        public init(readCountNormalized: UInt64? = nil, readSizeBytes: UInt64? = nil, writeCountNormalized: UInt64? = nil, writeSizeBytes: UInt64? = nil) {
            self.readCountNormalized = readCountNormalized
            self.readSizeBytes = readSizeBytes
            self.writeCountNormalized = writeCountNormalized
            self.writeSizeBytes = writeSizeBytes
        }
    }
}
