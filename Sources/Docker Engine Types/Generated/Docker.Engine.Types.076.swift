import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PluginsInfo: Hashable, Sendable, JSON.Coded {
        @Named("Volume")
        public var volume: [String]?
        @Named("Network")
        public var network: [String]?
        @Named("Authorization")
        public var authorization: [String]?
        @Named("Log")
        public var log: [String]?

        public init(volume: [String]? = nil, network: [String]? = nil, authorization: [String]? = nil, log: [String]? = nil) {
            self.volume = volume
            self.network = network
            self.authorization = authorization
            self.log = log
        }
    }
}
