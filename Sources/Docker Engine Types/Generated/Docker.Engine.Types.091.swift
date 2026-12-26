import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkStatus: Hashable, Sendable, JSON.Coded {
        @Named("IPAM")
        public var ipam: Docker.Engine.IPAMStatus?

        public init(ipam: Docker.Engine.IPAMStatus? = nil) {
            self.ipam = ipam
        }
    }
}
