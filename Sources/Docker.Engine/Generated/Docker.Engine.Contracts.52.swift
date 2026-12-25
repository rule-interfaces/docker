public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Docker.Engine.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Swarm: Swarm.Interface, Sendable {
        public protocol Interface {
            var initial: Docker.Engine.API.Swarm.Init { get }
            var join: Docker.Engine.API.Swarm.Join { get }
            var leave: Docker.Engine.API.Swarm.Leave { get }
            var update: Docker.Engine.API.Swarm.Update { get }
            var unlockkey: Docker.Engine.API.Swarm.Unlockkey { get }
            var unlock: Docker.Engine.API.Swarm.Unlock { get }
            func get() async throws(Docker.Engine.Failure) -> Docker.Engine.Swarm
        }
    }
}

extension Docker.Engine.API.Swarm: HTTP.Interface {}

extension Docker.Engine.API.Swarm.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/swarm"
    }
}
