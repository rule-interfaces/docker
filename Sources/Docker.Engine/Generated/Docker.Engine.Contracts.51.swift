import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Docker.Engine.API.Swarm {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Unlock: Unlock.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Docker.Engine.API.Swarm.Unlock.Request.Create) async throws(Docker.Engine.Failure)
        }
    }
}

extension Docker.Engine.API.Swarm.Unlock: HTTP.Interface {}

extension Docker.Engine.API.Swarm.Unlock.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/swarm/unlock"
        HTTP.Body.json(Docker.Engine.API.Swarm.Unlock.Request.Create.self)
    }
}

extension Docker.Engine.API.Swarm.Unlock {
    public enum Request {}
}

extension Docker.Engine.API.Swarm.Unlock.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("UnlockKey")
        public var unlockKey: String?

        public init(unlockKey: String? = nil) {
            self.unlockKey = unlockKey
        }
    }
}
