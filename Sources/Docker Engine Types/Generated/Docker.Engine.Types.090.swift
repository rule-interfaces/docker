import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointResource: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("EndpointID")
        public var endpointId: String?
        @Named("MacAddress")
        public var macAddress: String?
        @Named("IPv4Address")
        public var ipv4Address: String?
        @Named("IPv6Address")
        public var ipv6Address: String?

        public init(name: String? = nil, endpointId: String? = nil, macAddress: String? = nil, ipv4Address: String? = nil, ipv6Address: String? = nil) {
            self.name = name
            self.endpointId = endpointId
            self.macAddress = macAddress
            self.ipv4Address = ipv4Address
            self.ipv6Address = ipv6Address
        }
    }
}
