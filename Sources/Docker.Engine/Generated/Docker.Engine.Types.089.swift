import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointResource: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("EndpointID")
        public var endpointID: String?
        @Named("MacAddress")
        public var macAddress: String?
        @Named("IPv4Address")
        public var iPv4Address: String?
        @Named("IPv6Address")
        public var iPv6Address: String?

        public init(name: String? = nil, endpointID: String? = nil, macAddress: String? = nil, iPv4Address: String? = nil, iPv6Address: String? = nil) {
            self.name = name
            self.endpointID = endpointID
            self.macAddress = macAddress
            self.iPv4Address = iPv4Address
            self.iPv6Address = iPv6Address
        }
    }
}
