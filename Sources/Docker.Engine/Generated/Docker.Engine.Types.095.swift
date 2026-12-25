import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectVersion: Hashable, Sendable, JSON.Coded {
        @Named("Index")
        public var index: Int64?

        public init(index: Int64? = nil) {
            self.index = index
        }
    }
}
