import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkSettings: Hashable, Sendable, JSON.Coded {
        @Named("SandboxID")
        public var sandboxID: String?
        @Named("SandboxKey")
        public var sandboxKey: String?
        @Named("Ports")
        public var ports: [String: [Docker.Engine.PortBinding]]?
        @Named("Networks")
        public var networks: [String: Docker.Engine.EndpointSettings]?

        public init(sandboxID: String? = nil, sandboxKey: String? = nil, ports: [String: [Docker.Engine.PortBinding]]? = nil, networks: [String: Docker.Engine.EndpointSettings]? = nil) {
            self.sandboxID = sandboxID
            self.sandboxKey = sandboxKey
            self.ports = ports
            self.networks = networks
        }
    }
}
