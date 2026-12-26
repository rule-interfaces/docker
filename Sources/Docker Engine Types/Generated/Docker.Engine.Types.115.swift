public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerCPUUsage: Hashable, Sendable, JSON.Coded {
        public var totalUsage: UInt64?
        public var percpuUsage: [UInt64]?
        public var usageInKernelmode: UInt64?
        public var usageInUsermode: UInt64?

        public init(totalUsage: UInt64? = nil, percpuUsage: [UInt64]? = nil, usageInKernelmode: UInt64? = nil, usageInUsermode: UInt64? = nil) {
            self.totalUsage = totalUsage
            self.percpuUsage = percpuUsage
            self.usageInKernelmode = usageInKernelmode
            self.usageInUsermode = usageInUsermode
        }
    }
}
