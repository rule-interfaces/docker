public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerStatsResponse: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var osType: String?
        public var read: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var cpuStats: Docker.Engine.ContainerCPUStats?
        public var memoryStats: Docker.Engine.ContainerMemoryStats?
        public var networks: [String: Docker.Engine.ContainerNetworkStats]?
        public var pidsStats: Docker.Engine.ContainerPidsStats?
        public var blkioStats: Docker.Engine.ContainerBlkioStats?
        public var numProcs: UInt32?
        public var storageStats: Docker.Engine.ContainerStorageStats?
        public var preread: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var precpuStats: Docker.Engine.ContainerCPUStats?

        public init(
            id: String? = nil,
            name: String? = nil,
            osType: String? = nil,
            read: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            cpuStats: Docker.Engine.ContainerCPUStats? = nil,
            memoryStats: Docker.Engine.ContainerMemoryStats? = nil,
            networks: [String: Docker.Engine.ContainerNetworkStats]? = nil,
            pidsStats: Docker.Engine.ContainerPidsStats? = nil,
            blkioStats: Docker.Engine.ContainerBlkioStats? = nil,
            numProcs: UInt32? = nil,
            storageStats: Docker.Engine.ContainerStorageStats? = nil,
            preread: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            precpuStats: Docker.Engine.ContainerCPUStats? = nil
        ) {
            self.id = id
            self.name = name
            self.osType = osType
            self.read = read
            self.cpuStats = cpuStats
            self.memoryStats = memoryStats
            self.networks = networks
            self.pidsStats = pidsStats
            self.blkioStats = blkioStats
            self.numProcs = numProcs
            self.storageStats = storageStats
            self.preread = preread
            self.precpuStats = precpuStats
        }
    }
}
