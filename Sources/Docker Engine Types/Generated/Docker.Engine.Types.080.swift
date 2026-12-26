import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Commit: Hashable, Sendable, JSON.Coded {
        @Named("ID")
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}
