import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IDResponse: Hashable, Sendable, JSON.Coded {
        @Named("Id")
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
