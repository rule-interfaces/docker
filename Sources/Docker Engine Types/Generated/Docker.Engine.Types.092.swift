import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointIPAMConfig: Hashable, Sendable, JSON.Coded {
        @Named("IPv4Address")
        public var ipv4Address: String?
        @Named("IPv6Address")
        public var ipv6Address: String?
        @Named("LinkLocalIPs")
        public var linkLocalIps: [String]?

        public init(ipv4Address: String? = nil, ipv6Address: String? = nil, linkLocalIps: [String]? = nil) {
            self.ipv4Address = ipv4Address
            self.ipv6Address = ipv6Address
            self.linkLocalIps = linkLocalIps
        }
    }
}
