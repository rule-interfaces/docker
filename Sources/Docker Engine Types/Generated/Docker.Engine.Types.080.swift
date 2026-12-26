import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Commit: Hashable, Sendable, JSON.Coded {
        @Named("ID")
        public var iD: String?

        public init(iD: String? = nil) {
            self.iD = iD
        }
    }
}
