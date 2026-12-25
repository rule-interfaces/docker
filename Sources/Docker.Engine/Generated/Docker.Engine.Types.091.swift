import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointIPAMConfig: Hashable, Sendable, JSON.Coded {
        @Named("IPv4Address")
        public var iPv4Address: String?
        @Named("IPv6Address")
        public var iPv6Address: String?
        @Named("LinkLocalIPs")
        public var linkLocalIPs: [String]?

        public init(iPv4Address: String? = nil, iPv6Address: String? = nil, linkLocalIPs: [String]? = nil) {
            self.iPv4Address = iPv4Address
            self.iPv6Address = iPv6Address
            self.linkLocalIPs = linkLocalIPs
        }
    }
}
