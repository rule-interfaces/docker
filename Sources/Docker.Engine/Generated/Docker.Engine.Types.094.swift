import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PluginEnv: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String
        @Named("Description")
        public var description: String
        @Named("Settable")
        public var settable: [String]
        @Named("Value")
        public var value: String

        public init(name: String, description: String, settable: [String], value: String) {
            self.name = name
            self.description = description
            self.settable = settable
            self.value = value
        }
    }
}
