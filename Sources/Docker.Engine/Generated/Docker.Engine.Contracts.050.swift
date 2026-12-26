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
    public struct Unlockkey: Unlockkey.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Docker.Engine.Failure) -> DockerEngineContracts.API.Swarm.Unlockkey.Reply.Get
        }
    }
}

extension DockerEngineContracts.API.Swarm.Unlockkey: HTTP.Interface {}

extension DockerEngineContracts.API.Swarm.Unlockkey.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/swarm/unlockkey"
    }
}

extension DockerEngineContracts.API.Swarm.Unlockkey {
    public enum Reply {}
}

extension DockerEngineContracts.API.Swarm.Unlockkey.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("UnlockKey")
        public var unlockKey: String?

        public init(unlockKey: String? = nil) {
            self.unlockKey = unlockKey
        }
    }
}
