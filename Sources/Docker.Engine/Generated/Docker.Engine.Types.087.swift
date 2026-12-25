import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IPAMConfig: Hashable, Sendable, JSON.Coded {
        @Named("Subnet")
        public var subnet: String?
        @Named("IPRange")
        public var iPRange: String?
        @Named("Gateway")
        public var gateway: String?
        @Named("AuxiliaryAddresses")
        public var auxiliaryAddresses: [String: String]?

        public init(subnet: String? = nil, iPRange: String? = nil, gateway: String? = nil, auxiliaryAddresses: [String: String]? = nil) {
            self.subnet = subnet
            self.iPRange = iPRange
            self.gateway = gateway
            self.auxiliaryAddresses = auxiliaryAddresses
        }
    }
}
