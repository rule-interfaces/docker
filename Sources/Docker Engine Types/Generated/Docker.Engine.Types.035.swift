import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IPAM: Hashable, Sendable, JSON.Coded {
        @Named("Driver")
        public var driver: String?
        @Named("Config")
        public var config: [Docker.Engine.IPAMConfig]?
        @Named("Options")
        public var options: [String: String]?

        public init(driver: String? = nil, config: [Docker.Engine.IPAMConfig]? = nil, options: [String: String]? = nil) {
            self.driver = driver
            self.config = config
            self.options = options
        }
    }
}
