public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerCPUUsage: Hashable, Sendable, JSON.Coded {
        public var totalUsage: Int64?
        public var percpuUsage: [Int64]?
        public var usageInKernelmode: Int64?
        public var usageInUsermode: Int64?

        public init(totalUsage: Int64? = nil, percpuUsage: [Int64]? = nil, usageInKernelmode: Int64? = nil, usageInUsermode: Int64? = nil) {
            self.totalUsage = totalUsage
            self.percpuUsage = percpuUsage
            self.usageInKernelmode = usageInKernelmode
            self.usageInUsermode = usageInUsermode
        }
    }
}
