import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EngineDescription: Hashable, Sendable, JSON.Coded {
        @Named("EngineVersion")
        public var engineVersion: String?
        @Named("Labels")
        public var labels: [String: String]?
        @Named("Plugins")
        public var plugins: [Docker.Engine.EngineDescription.Plugins]?

        public init(engineVersion: String? = nil, labels: [String: String]? = nil, plugins: [Docker.Engine.EngineDescription.Plugins]? = nil) {
            self.engineVersion = engineVersion
            self.labels = labels
            self.plugins = plugins
        }
    }
}

extension Docker.Engine.EngineDescription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Plugins: Hashable, Sendable, JSON.Coded {
        @Named("Type")
        public var type: String?
        @Named("Name")
        public var name: String?

        public init(type: String? = nil, name: String? = nil) {
            self.type = type
            self.name = name
        }
    }
}
