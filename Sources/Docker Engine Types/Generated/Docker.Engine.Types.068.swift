public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerNetworkStats: Hashable, Sendable, JSON.Coded {
        public var rxBytes: UInt64?
        public var rxPackets: UInt64?
        public var rxErrors: UInt64?
        public var rxDropped: UInt64?
        public var txBytes: UInt64?
        public var txPackets: UInt64?
        public var txErrors: UInt64?
        public var txDropped: UInt64?
        public var endpointId: String?
        public var instanceId: String?

        public init(
            rxBytes: UInt64? = nil,
            rxPackets: UInt64? = nil,
            rxErrors: UInt64? = nil,
            rxDropped: UInt64? = nil,
            txBytes: UInt64? = nil,
            txPackets: UInt64? = nil,
            txErrors: UInt64? = nil,
            txDropped: UInt64? = nil,
            endpointId: String? = nil,
            instanceId: String? = nil
        ) {
            self.rxBytes = rxBytes
            self.rxPackets = rxPackets
            self.rxErrors = rxErrors
            self.rxDropped = rxDropped
            self.txBytes = txBytes
            self.txPackets = txPackets
            self.txErrors = txErrors
            self.txDropped = txDropped
            self.endpointId = endpointId
            self.instanceId = instanceId
        }
    }
}
