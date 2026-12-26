import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PortBinding: Hashable, Sendable, JSON.Coded {
        @Named("HostIp")
        public var hostIp: String?
        @Named("HostPort")
        public var hostPort: String?

        public init(hostIp: String? = nil, hostPort: String? = nil) {
            self.hostIp = hostIp
            self.hostPort = hostPort
        }
    }
}
