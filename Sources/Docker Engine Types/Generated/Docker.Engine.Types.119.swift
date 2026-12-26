import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullIdentity: Hashable, Sendable, JSON.Coded {
        @Named("Repository")
        public var repository: String?

        public init(repository: String? = nil) {
            self.repository = repository
        }
    }
}
