import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubnetStatus: Hashable, Sendable, JSON.Coded {
        @Named("IPsInUse")
        public var ipsInUse: UInt64?
        @Named("DynamicIPsAvailable")
        public var dynamicIpsAvailable: UInt64?

        public init(ipsInUse: UInt64? = nil, dynamicIpsAvailable: UInt64? = nil) {
            self.ipsInUse = ipsInUse
            self.dynamicIpsAvailable = dynamicIpsAvailable
        }
    }
}
