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
    public struct Unlockkey: Unlockkey.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Docker.Engine.Failure) -> Docker.Engine.API.Swarm.Unlockkey.Reply.Get
        }
    }
}

extension Docker.Engine.API.Swarm.Unlockkey: HTTP.Interface {}

extension Docker.Engine.API.Swarm.Unlockkey.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/swarm/unlockkey"
    }
}

extension Docker.Engine.API.Swarm.Unlockkey {
    public enum Reply {}
}

extension Docker.Engine.API.Swarm.Unlockkey.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("UnlockKey")
        public var unlockKey: String?

        public init(unlockKey: String? = nil) {
            self.unlockKey = unlockKey
        }
    }
}
