import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Platform: Hashable, Sendable, JSON.Coded {
        @Named("Architecture")
        public var architecture: String?
        @Named("OS")
        public var oS: String?

        public init(architecture: String? = nil, oS: String? = nil) {
            self.architecture = architecture
            self.oS = oS
        }
    }
}
