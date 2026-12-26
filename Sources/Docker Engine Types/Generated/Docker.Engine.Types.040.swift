import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PluginPrivilege: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("Description")
        public var description: String?
        @Named("Value")
        public var value: [String]?

        public init(name: String? = nil, description: String? = nil, value: [String]? = nil) {
            self.name = name
            self.description = description
            self.value = value
        }
    }
}
