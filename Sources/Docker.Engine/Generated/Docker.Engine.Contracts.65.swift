public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Docker.Engine {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var containers: Docker.Engine.API.Containers { get }
            var images: Docker.Engine.API.Images { get }
            var build: Docker.Engine.API.Build { get }
            var auth: Docker.Engine.API.Auth { get }
            var info: Docker.Engine.API.Info { get }
            var version: Docker.Engine.API.Version { get }
            var ping: Docker.Engine.API.Ping { get }
            var commit: Docker.Engine.API.Commit { get }
            var events: Docker.Engine.API.Events { get }
            var system: Docker.Engine.API.System { get }
            var exec: Docker.Engine.API.Exec { get }
            var volumes: Docker.Engine.API.Volumes { get }
            var networks: Docker.Engine.API.Networks { get }
            var plugins: Docker.Engine.API.Plugins { get }
            var nodes: Docker.Engine.API.Nodes { get }
            var swarm: Docker.Engine.API.Swarm { get }
            var services: Docker.Engine.API.Services { get }
            var tasks: Docker.Engine.API.Tasks { get }
            var secrets: Docker.Engine.API.Secrets { get }
            var configs: Docker.Engine.API.Configs { get }
            var distribution: Docker.Engine.API.Distribution { get }
            var session: Docker.Engine.API.Session { get }
        }
    }
}

extension Docker.Engine.API: HTTP.Interface {}
