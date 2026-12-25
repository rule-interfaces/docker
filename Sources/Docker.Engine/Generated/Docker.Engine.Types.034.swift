import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfigReference: Hashable, Sendable, JSON.Coded {
        @Named("Network")
        public var network: String?

        public init(network: String? = nil) {
            self.network = network
        }
    }
}
