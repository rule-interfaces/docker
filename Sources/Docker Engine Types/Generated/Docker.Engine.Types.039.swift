import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointSettings: Hashable, Sendable, JSON.Coded {
        @Named("IPAMConfig")
        public var iPAMConfig: Docker.Engine.EndpointIPAMConfig?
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
        public var networkID: String?
        @Named("EndpointID")
        public var endpointID: String?
        @Named("Gateway")
        public var gateway: String?
        @Named("IPAddress")
        public var iPAddress: String?
        @Named("IPPrefixLen")
        public var iPPrefixLen: Int64?
        @Named("IPv6Gateway")
        public var iPv6Gateway: String?
        @Named("GlobalIPv6Address")
        public var globalIPv6Address: String?
        @Named("GlobalIPv6PrefixLen")
        public var globalIPv6PrefixLen: Int64?
        @Named("DNSNames")
        public var dNSNames: [String]?

        public init(
            iPAMConfig: Docker.Engine.EndpointIPAMConfig? = nil,
            links: [String]? = nil,
            macAddress: String? = nil,
            aliases: [String]? = nil,
            driverOpts: [String: String]? = nil,
            gwPriority: Int64? = nil,
            networkID: String? = nil,
            endpointID: String? = nil,
            gateway: String? = nil,
            iPAddress: String? = nil,
            iPPrefixLen: Int64? = nil,
            iPv6Gateway: String? = nil,
            globalIPv6Address: String? = nil,
            globalIPv6PrefixLen: Int64? = nil,
            dNSNames: [String]? = nil
        ) {
            self.iPAMConfig = iPAMConfig
            self.links = links
            self.macAddress = macAddress
            self.aliases = aliases
            self.driverOpts = driverOpts
            self.gwPriority = gwPriority
            self.networkID = networkID
            self.endpointID = endpointID
            self.gateway = gateway
            self.iPAddress = iPAddress
            self.iPPrefixLen = iPPrefixLen
            self.iPv6Gateway = iPv6Gateway
            self.globalIPv6Address = globalIPv6Address
            self.globalIPv6PrefixLen = globalIPv6PrefixLen
            self.dNSNames = dNSNames
        }
    }
}
