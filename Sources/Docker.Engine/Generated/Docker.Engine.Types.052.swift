import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Driver: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String
        @Named("Options")
        public var options: [String: String]?

        public init(name: String, options: [String: String]? = nil) {
            self.name = name
            self.options = options
        }
    }
}
