public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DockerEngineContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var containers: DockerEngineContracts.API.Containers { get }
            var images: DockerEngineContracts.API.Images { get }
            var build: DockerEngineContracts.API.Build { get }
            var auth: DockerEngineContracts.API.Auth { get }
            var info: DockerEngineContracts.API.Info { get }
            var version: DockerEngineContracts.API.Version { get }
            var ping: DockerEngineContracts.API.Ping { get }
            var commit: DockerEngineContracts.API.Commit { get }
            var events: DockerEngineContracts.API.Events { get }
            var system: DockerEngineContracts.API.System { get }
            var exec: DockerEngineContracts.API.Exec { get }
            var volumes: DockerEngineContracts.API.Volumes { get }
            var networks: DockerEngineContracts.API.Networks { get }
            var plugins: DockerEngineContracts.API.Plugins { get }
            var nodes: DockerEngineContracts.API.Nodes { get }
            var swarm: DockerEngineContracts.API.Swarm { get }
            var services: DockerEngineContracts.API.Services { get }
            var tasks: DockerEngineContracts.API.Tasks { get }
            var secrets: DockerEngineContracts.API.Secrets { get }
            var configs: DockerEngineContracts.API.Configs { get }
            var distribution: DockerEngineContracts.API.Distribution { get }
            var session: DockerEngineContracts.API.Session { get }
        }
    }
}

extension DockerEngineContracts.API: HTTP.Interface {}
