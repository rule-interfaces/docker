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
    public struct Unlock: Unlock.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DockerEngineContracts.API.Swarm.Unlock.Request.Create) async throws(Docker.Engine.Failure)
        }
    }
}

extension DockerEngineContracts.API.Swarm.Unlock: HTTP.Interface {}

extension DockerEngineContracts.API.Swarm.Unlock.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/swarm/unlock"
        HTTP.Body.json(DockerEngineContracts.API.Swarm.Unlock.Request.Create.self)
    }
}

extension DockerEngineContracts.API.Swarm.Unlock {
    public enum Request {}
}

extension DockerEngineContracts.API.Swarm.Unlock.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("UnlockKey")
        public var unlockKey: String?

        public init(unlockKey: String? = nil) {
            self.unlockKey = unlockKey
        }
    }
}
