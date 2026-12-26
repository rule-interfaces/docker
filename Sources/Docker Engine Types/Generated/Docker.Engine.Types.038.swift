public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkInspect: Hashable, Sendable, JSON.Coded {
        @Named("Containers")
        public var containers: [String: Docker.Engine.EndpointResource]?
        @Named("Services")
        public var services: [String: JSON]?
        @Named("Status")
        public var status: Docker.Engine.NetworkStatus?
        @Named("Name")
        public var name: String?
        @Named("Id")
        public var id: String?
        @Named("Created")
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("Scope")
        public var scope: String?
        @Named("Driver")
        public var driver: String?
        @Named("EnableIPv4")
        public var enableIpv4: Bool?
        @Named("EnableIPv6")
        public var enableIpv6: Bool?
        @Named("IPAM")
        public var ipam: Docker.Engine.IPAM?
        @Named("Internal")
        public var `internal`: Bool?
        @Named("Attachable")
        public var attachable: Bool?
        @Named("Ingress")
        public var ingress: Bool?
        @Named("ConfigFrom")
        public var configFrom: Docker.Engine.ConfigReference?
        @Named("ConfigOnly")
        public var configOnly: Bool?
        @Named("Options")
        public var options: [String: String]?
        @Named("Labels")
        public var labels: [String: String]?
        @Named("Peers")
        public var peers: [Docker.Engine.PeerInfo]?

        public init(
            containers: [String: Docker.Engine.EndpointResource]? = nil,
            services: [String: JSON]? = nil,
            status: Docker.Engine.NetworkStatus? = nil,
            name: String? = nil,
            id: String? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            scope: String? = nil,
            driver: String? = nil,
            enableIpv4: Bool? = nil,
            enableIpv6: Bool? = nil,
            ipam: Docker.Engine.IPAM? = nil,
            internal: Bool? = nil,
            attachable: Bool? = nil,
            ingress: Bool? = nil,
            configFrom: Docker.Engine.ConfigReference? = nil,
            configOnly: Bool? = nil,
            options: [String: String]? = nil,
            labels: [String: String]? = nil,
            peers: [Docker.Engine.PeerInfo]? = nil
        ) {
            self.containers = containers
            self.services = services
            self.status = status
            self.name = name
            self.id = id
            self.created = created
            self.scope = scope
            self.driver = driver
            self.enableIpv4 = enableIpv4
            self.enableIpv6 = enableIpv6
            self.ipam = ipam
            self.`internal` = `internal`
            self.attachable = attachable
            self.ingress = ingress
            self.configFrom = configFrom
            self.configOnly = configOnly
            self.options = options
            self.labels = labels
            self.peers = peers
        }
    }
}
