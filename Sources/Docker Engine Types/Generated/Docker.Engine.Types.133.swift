import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubnetStatus: Hashable, Sendable, JSON.Coded {
        @Named("IPsInUse")
        public var iPsInUse: UInt64?
        @Named("DynamicIPsAvailable")
        public var dynamicIPsAvailable: UInt64?

        public init(iPsInUse: UInt64? = nil, dynamicIPsAvailable: UInt64? = nil) {
            self.iPsInUse = iPsInUse
            self.dynamicIPsAvailable = dynamicIPsAvailable
        }
    }
}
