import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkAttachment: Hashable, Sendable, JSON.Coded {
        @Named("Network")
        public var network: Docker.Engine.Network?
        @Named("Addresses")
        public var addresses: [String]?

        public init(network: Docker.Engine.Network? = nil, addresses: [String]? = nil) {
            self.network = network
            self.addresses = addresses
        }
    }
}
