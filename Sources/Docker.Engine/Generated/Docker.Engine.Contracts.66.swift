extension Docker.Engine {
    public struct Path: Sendable {
        let contract: Docker.Engine.API
        public var containers: Docker.Engine.Path.Containers { .init(contract: contract) }
        public var images: Docker.Engine.Path.Images { .init(contract: contract) }
        public var build: Docker.Engine.Path.Build { .init(contract: contract) }
        public var auth: Docker.Engine.Path.Auth { .init(contract: contract) }
        public var info: Docker.Engine.Path.Info { .init(contract: contract) }
        public var version: Docker.Engine.Path.Version { .init(contract: contract) }
        public var ping: Docker.Engine.Path.Ping { .init(contract: contract) }
        public var commit: Docker.Engine.Path.Commit { .init(contract: contract) }
        public var events: Docker.Engine.Path.Events { .init(contract: contract) }
        public var system: Docker.Engine.Path.System { .init(contract: contract) }
        public var exec: Docker.Engine.Path.Exec { .init(contract: contract) }
        public var volumes: Docker.Engine.Path.Volumes { .init(contract: contract) }
        public var networks: Docker.Engine.Path.Networks { .init(contract: contract) }
        public var plugins: Docker.Engine.Path.Plugins { .init(contract: contract) }
        public var nodes: Docker.Engine.Path.Nodes { .init(contract: contract) }
        public var swarm: Docker.Engine.Path.Swarm { .init(contract: contract) }
        public var services: Docker.Engine.Path.Services { .init(contract: contract) }
        public var tasks: Docker.Engine.Path.Tasks { .init(contract: contract) }
        public var secrets: Docker.Engine.Path.Secrets { .init(contract: contract) }
        public var configs: Docker.Engine.Path.Configs { .init(contract: contract) }
        public var distribution: Docker.Engine.Path.Distribution { .init(contract: contract) }
        public var session: Docker.Engine.Path.Session { .init(contract: contract) }

        public init(_ api: Docker.Engine.API) { contract = api }
    }
}
