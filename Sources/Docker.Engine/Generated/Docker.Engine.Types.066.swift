public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerCPUStats: Hashable, Sendable, JSON.Coded {
        public var cpuUsage: Docker.Engine.ContainerCPUUsage?
        public var systemCpuUsage: Int64?
        public var onlineCpus: Int64?
        public var throttlingData: Docker.Engine.ContainerThrottlingData?

        public init(cpuUsage: Docker.Engine.ContainerCPUUsage? = nil, systemCpuUsage: Int64? = nil, onlineCpus: Int64? = nil, throttlingData: Docker.Engine.ContainerThrottlingData? = nil) {
            self.cpuUsage = cpuUsage
            self.systemCpuUsage = systemCpuUsage
            self.onlineCpus = onlineCpus
            self.throttlingData = throttlingData
        }
    }
}
