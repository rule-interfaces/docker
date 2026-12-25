import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkStatus: Hashable, Sendable, JSON.Coded {
        @Named("IPAM")
        public var iPAM: Docker.Engine.IPAMStatus?

        public init(iPAM: Docker.Engine.IPAMStatus? = nil) {
            self.iPAM = iPAM
        }
    }
}
