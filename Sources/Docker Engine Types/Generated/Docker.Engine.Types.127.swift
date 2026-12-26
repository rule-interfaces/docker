import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PortStatus: Hashable, Sendable, JSON.Coded {
        @Named("Ports")
        public var ports: [Docker.Engine.EndpointPortConfig]?

        public init(ports: [Docker.Engine.EndpointPortConfig]? = nil) {
            self.ports = ports
        }
    }
}
