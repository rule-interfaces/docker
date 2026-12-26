import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IPAMStatus: Hashable, Sendable, JSON.Coded {
        @Named("Subnets")
        public var subnets: [String: Docker.Engine.SubnetStatus]?

        public init(subnets: [String: Docker.Engine.SubnetStatus]? = nil) {
            self.subnets = subnets
        }
    }
}
