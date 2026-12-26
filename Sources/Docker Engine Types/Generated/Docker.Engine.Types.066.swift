public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerCPUStats: Hashable, Sendable, JSON.Coded {
        public var cpuUsage: Docker.Engine.ContainerCPUUsage?
        public var systemCpuUsage: UInt64?
        public var onlineCpus: UInt32?
        public var throttlingData: Docker.Engine.ContainerThrottlingData?

        public init(cpuUsage: Docker.Engine.ContainerCPUUsage? = nil, systemCpuUsage: UInt64? = nil, onlineCpus: UInt32? = nil, throttlingData: Docker.Engine.ContainerThrottlingData? = nil) {
            self.cpuUsage = cpuUsage
            self.systemCpuUsage = systemCpuUsage
            self.onlineCpus = onlineCpus
            self.throttlingData = throttlingData
        }
    }
}
