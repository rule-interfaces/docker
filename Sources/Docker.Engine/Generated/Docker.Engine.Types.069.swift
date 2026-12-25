public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerBlkioStats: Hashable, Sendable, JSON.Coded {
        public var ioServiceBytesRecursive: [Docker.Engine.ContainerBlkioStatEntry?]?
        public var ioServicedRecursive: [Docker.Engine.ContainerBlkioStatEntry?]?
        public var ioQueueRecursive: [Docker.Engine.ContainerBlkioStatEntry?]?
        public var ioServiceTimeRecursive: [Docker.Engine.ContainerBlkioStatEntry?]?
        public var ioWaitTimeRecursive: [Docker.Engine.ContainerBlkioStatEntry?]?
        public var ioMergedRecursive: [Docker.Engine.ContainerBlkioStatEntry?]?
        public var ioTimeRecursive: [Docker.Engine.ContainerBlkioStatEntry?]?
        public var sectorsRecursive: [Docker.Engine.ContainerBlkioStatEntry?]?

        public init(
            ioServiceBytesRecursive: [Docker.Engine.ContainerBlkioStatEntry?]? = nil,
            ioServicedRecursive: [Docker.Engine.ContainerBlkioStatEntry?]? = nil,
            ioQueueRecursive: [Docker.Engine.ContainerBlkioStatEntry?]? = nil,
            ioServiceTimeRecursive: [Docker.Engine.ContainerBlkioStatEntry?]? = nil,
            ioWaitTimeRecursive: [Docker.Engine.ContainerBlkioStatEntry?]? = nil,
            ioMergedRecursive: [Docker.Engine.ContainerBlkioStatEntry?]? = nil,
            ioTimeRecursive: [Docker.Engine.ContainerBlkioStatEntry?]? = nil,
            sectorsRecursive: [Docker.Engine.ContainerBlkioStatEntry?]? = nil
        ) {
            self.ioServiceBytesRecursive = ioServiceBytesRecursive
            self.ioServicedRecursive = ioServicedRecursive
            self.ioQueueRecursive = ioQueueRecursive
            self.ioServiceTimeRecursive = ioServiceTimeRecursive
            self.ioWaitTimeRecursive = ioWaitTimeRecursive
            self.ioMergedRecursive = ioMergedRecursive
            self.ioTimeRecursive = ioTimeRecursive
            self.sectorsRecursive = sectorsRecursive
        }
    }
}
