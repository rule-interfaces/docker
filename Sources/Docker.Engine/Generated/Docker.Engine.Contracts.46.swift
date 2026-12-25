import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Docker.Engine.API.Swarm {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Init: Init.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Docker.Engine.API.Swarm.Init.Request.Create) async throws(Docker.Engine.Failure) -> String
        }
    }
}

extension Docker.Engine.API.Swarm.Init: HTTP.Interface {}

extension Docker.Engine.API.Swarm.Init.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/swarm/init"
        HTTP.Body.json(Docker.Engine.API.Swarm.Init.Request.Create.self)
    }
}

extension Docker.Engine.API.Swarm.Init {
    public enum Request {}
}

extension Docker.Engine.API.Swarm.Init.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("ListenAddr")
        public var listenAddr: String?
        @Named("AdvertiseAddr")
        public var advertiseAddr: String?
        @Named("DataPathAddr")
        public var dataPathAddr: String?
        @Named("DataPathPort")
        public var dataPathPort: Int64?
        @Named("DefaultAddrPool")
        public var defaultAddrPool: [String]?
        @Named("ForceNewCluster")
        public var forceNewCluster: Bool?
        @Named("SubnetSize")
        public var subnetSize: Int64?
        @Named("Spec")
        public var spec: Docker.Engine.SwarmSpec?

        public init(
            listenAddr: String? = nil,
            advertiseAddr: String? = nil,
            dataPathAddr: String? = nil,
            dataPathPort: Int64? = nil,
            defaultAddrPool: [String]? = nil,
            forceNewCluster: Bool? = nil,
            subnetSize: Int64? = nil,
            spec: Docker.Engine.SwarmSpec? = nil
        ) {
            self.listenAddr = listenAddr
            self.advertiseAddr = advertiseAddr
            self.dataPathAddr = dataPathAddr
            self.dataPathPort = dataPathPort
            self.defaultAddrPool = defaultAddrPool
            self.forceNewCluster = forceNewCluster
            self.subnetSize = subnetSize
            self.spec = spec
        }
    }
}
