import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointSettings: Hashable, Sendable, JSON.Coded {
        @Named("IPAMConfig")
        public var ipamConfig: Docker.Engine.EndpointIPAMConfig?
        @Named("Links")
        public var links: [String]?
        @Named("MacAddress")
        public var macAddress: String?
        @Named("Aliases")
        public var aliases: [String]?
        @Named("DriverOpts")
        public var driverOpts: [String: String]?
        @Named("GwPriority")
        public var gwPriority: Int64?
        @Named("NetworkID")
        public var networkId: String?
        @Named("EndpointID")
        public var endpointId: String?
        @Named("Gateway")
        public var gateway: String?
        @Named("IPAddress")
        public var ipAddress: String?
        @Named("IPPrefixLen")
        public var ipPrefixLen: Int64?
        @Named("IPv6Gateway")
        public var ipv6Gateway: String?
        @Named("GlobalIPv6Address")
        public var globalIpv6Address: String?
        @Named("GlobalIPv6PrefixLen")
        public var globalIpv6PrefixLen: Int64?
        @Named("DNSNames")
        public var dnsNames: [String]?

        public init(
            ipamConfig: Docker.Engine.EndpointIPAMConfig? = nil,
            links: [String]? = nil,
            macAddress: String? = nil,
            aliases: [String]? = nil,
            driverOpts: [String: String]? = nil,
            gwPriority: Int64? = nil,
            networkId: String? = nil,
            endpointId: String? = nil,
            gateway: String? = nil,
            ipAddress: String? = nil,
            ipPrefixLen: Int64? = nil,
            ipv6Gateway: String? = nil,
            globalIpv6Address: String? = nil,
            globalIpv6PrefixLen: Int64? = nil,
            dnsNames: [String]? = nil
        ) {
            self.ipamConfig = ipamConfig
            self.links = links
            self.macAddress = macAddress
            self.aliases = aliases
            self.driverOpts = driverOpts
            self.gwPriority = gwPriority
            self.networkId = networkId
            self.endpointId = endpointId
            self.gateway = gateway
            self.ipAddress = ipAddress
            self.ipPrefixLen = ipPrefixLen
            self.ipv6Gateway = ipv6Gateway
            self.globalIpv6Address = globalIpv6Address
            self.globalIpv6PrefixLen = globalIpv6PrefixLen
            self.dnsNames = dnsNames
        }
    }
}
