import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistryServiceConfig: Hashable, Sendable, JSON.Coded {
        @Named("InsecureRegistryCIDRs")
        public var insecureRegistryCIDRs: [String]?
        @Named("IndexConfigs")
        public var indexConfigs: [String: Docker.Engine.IndexInfo]?
        @Named("Mirrors")
        public var mirrors: [String]?

        public init(insecureRegistryCIDRs: [String]? = nil, indexConfigs: [String: Docker.Engine.IndexInfo]? = nil, mirrors: [String]? = nil) {
            self.insecureRegistryCIDRs = insecureRegistryCIDRs
            self.indexConfigs = indexConfigs
            self.mirrors = mirrors
        }
    }
}
