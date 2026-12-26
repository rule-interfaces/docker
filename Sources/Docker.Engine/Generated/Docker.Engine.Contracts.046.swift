import Coder_Macros
public import Docker_Engine_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DockerEngineContracts.API.Swarm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Init: Init.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DockerEngineContracts.API.Swarm.Init.Request.Create) async throws(Docker.Engine.Failure) -> String
        }
    }
}

extension DockerEngineContracts.API.Swarm.Init: HTTP.Interface {}

extension DockerEngineContracts.API.Swarm.Init.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/swarm/init"
        HTTP.Body.json(DockerEngineContracts.API.Swarm.Init.Request.Create.self)
    }
}

extension DockerEngineContracts.API.Swarm.Init {
    public enum Request {}
}

extension DockerEngineContracts.API.Swarm.Init.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("ListenAddr")
        public var listenAddr: String?
        @Named("AdvertiseAddr")
        public var advertiseAddr: String?
        @Named("DataPathAddr")
        public var dataPathAddr: String?
        @Named("DataPathPort")
        public var dataPathPort: UInt32?
        @Named("DefaultAddrPool")
        public var defaultAddrPool: [String]?
        @Named("ForceNewCluster")
        public var forceNewCluster: Bool?
        @Named("SubnetSize")
        public var subnetSize: UInt32?
        @Named("Spec")
        public var spec: Docker.Engine.SwarmSpec?

        public init(
            listenAddr: String? = nil,
            advertiseAddr: String? = nil,
            dataPathAddr: String? = nil,
            dataPathPort: UInt32? = nil,
            defaultAddrPool: [String]? = nil,
            forceNewCluster: Bool? = nil,
            subnetSize: UInt32? = nil,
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
