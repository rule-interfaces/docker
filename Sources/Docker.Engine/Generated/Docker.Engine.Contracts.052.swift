public import Docker_Engine_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DockerEngineContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Swarm: Swarm.Interface, Sendable {
        public protocol Interface {
            var `init`: DockerEngineContracts.API.Swarm.Init { get }
            var join: DockerEngineContracts.API.Swarm.Join { get }
            var leave: DockerEngineContracts.API.Swarm.Leave { get }
            var update: DockerEngineContracts.API.Swarm.Update { get }
            var unlockkey: DockerEngineContracts.API.Swarm.Unlockkey { get }
            var unlock: DockerEngineContracts.API.Swarm.Unlock { get }
            func get() async throws(Docker.Engine.Failure) -> Docker.Engine.Swarm
        }
    }
}

extension DockerEngineContracts.API.Swarm: HTTP.Interface {}

extension DockerEngineContracts.API.Swarm.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/swarm"
    }
}
