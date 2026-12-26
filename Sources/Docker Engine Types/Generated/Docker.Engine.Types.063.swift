import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkSettings: Hashable, Sendable, JSON.Coded {
        @Named("SandboxID")
        public var sandboxId: String?
        @Named("SandboxKey")
        public var sandboxKey: String?
        @Named("Ports")
        public var ports: [String: [Docker.Engine.PortBinding]]?
        @Named("Networks")
        public var networks: [String: Docker.Engine.EndpointSettings]?

        public init(sandboxId: String? = nil, sandboxKey: String? = nil, ports: [String: [Docker.Engine.PortBinding]]? = nil, networks: [String: Docker.Engine.EndpointSettings]? = nil) {
            self.sandboxId = sandboxId
            self.sandboxKey = sandboxKey
            self.ports = ports
            self.networks = networks
        }
    }
}
