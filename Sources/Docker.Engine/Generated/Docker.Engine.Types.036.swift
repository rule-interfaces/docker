import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkCreateResponse: Hashable, Sendable, JSON.Coded {
        @Named("Id")
        public var id: String
        @Named("Warning")
        public var warning: String

        public init(id: String, warning: String) {
            self.id = id
            self.warning = warning
        }
    }
}
