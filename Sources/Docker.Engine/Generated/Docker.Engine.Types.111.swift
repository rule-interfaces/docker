import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OCIPlatform: Hashable, Sendable, JSON.Coded {
        public var architecture: String?
        public var os: String?
        @Named("os.version")
        public var osVersion: String?
        @Named("os.features")
        public var osFeatures: [String]?
        public var variant: String?

        public init(architecture: String? = nil, os: String? = nil, osVersion: String? = nil, osFeatures: [String]? = nil, variant: String? = nil) {
            self.architecture = architecture
            self.os = os
            self.osVersion = osVersion
            self.osFeatures = osFeatures
            self.variant = variant
        }
    }
}
