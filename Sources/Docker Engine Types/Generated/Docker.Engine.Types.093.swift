import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PluginMount: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String
        @Named("Description")
        public var description: String
        @Named("Settable")
        public var settable: [String]
        @Named("Source")
        public var source: String
        @Named("Destination")
        public var destination: String
        @Named("Type")
        public var type: String
        @Named("Options")
        public var options: [String]

        public init(name: String, description: String, settable: [String], source: String, destination: String, type: String, options: [String]) {
            self.name = name
            self.description = description
            self.settable = settable
            self.source = source
            self.destination = destination
            self.type = type
            self.options = options
        }
    }
}
