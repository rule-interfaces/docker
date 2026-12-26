import Coder_Macros
public import Docker_Engine_Types
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DockerEngineContracts.API.Swarm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Join: Join.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DockerEngineContracts.API.Swarm.Join.Request.Create) async throws(Docker.Engine.Failure)
        }
    }
}

extension DockerEngineContracts.API.Swarm.Join: HTTP.Interface {}

extension DockerEngineContracts.API.Swarm.Join.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/swarm/join"
        HTTP.Body.json(DockerEngineContracts.API.Swarm.Join.Request.Create.self)
    }
}

extension DockerEngineContracts.API.Swarm.Join {
    public enum Request {}
}

extension DockerEngineContracts.API.Swarm.Join.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("ListenAddr")
        public var listenAddr: String
        @Named("RemoteAddrs")
        public var remoteAddrs: [String]
        @Named("JoinToken")
        public var joinToken: String
        @Named("AdvertiseAddr")
        public var advertiseAddr: String?
        @Named("DataPathAddr")
        public var dataPathAddr: String?

        public init(listenAddr: String, remoteAddrs: [String], joinToken: String, advertiseAddr: String? = nil, dataPathAddr: String? = nil) {
            self.listenAddr = listenAddr
            self.remoteAddrs = remoteAddrs
            self.joinToken = joinToken
            self.advertiseAddr = advertiseAddr
            self.dataPathAddr = dataPathAddr
        }
    }
}
