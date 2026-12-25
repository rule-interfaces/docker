import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubnetStatus: Hashable, Sendable, JSON.Coded {
        @Named("IPsInUse")
        public var iPsInUse: Int64?
        @Named("DynamicIPsAvailable")
        public var dynamicIPsAvailable: Int64?

        public init(iPsInUse: Int64? = nil, dynamicIPsAvailable: Int64? = nil) {
            self.iPsInUse = iPsInUse
            self.dynamicIPsAvailable = dynamicIPsAvailable
        }
    }
}
