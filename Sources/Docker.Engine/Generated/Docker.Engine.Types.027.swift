import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainersDiskUsage: Hashable, Sendable, JSON.Coded {
        @Named("ActiveCount")
        public var activeCount: Int64?
        @Named("TotalCount")
        public var totalCount: Int64?
        @Named("Reclaimable")
        public var reclaimable: Int64?
        @Named("TotalSize")
        public var totalSize: Int64?
        @Named("Items")
        public var items: [JSON]?

        public init(activeCount: Int64? = nil, totalCount: Int64? = nil, reclaimable: Int64? = nil, totalSize: Int64? = nil, items: [JSON]? = nil) {
            self.activeCount = activeCount
            self.totalCount = totalCount
            self.reclaimable = reclaimable
            self.totalSize = totalSize
            self.items = items
        }
    }
}
