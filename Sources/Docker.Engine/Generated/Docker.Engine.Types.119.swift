import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildIdentity: Hashable, Sendable, JSON.Coded {
        @Named("Ref")
        public var ref: String?
        @Named("CreatedAt")
        public var createdAt: String?

        public init(ref: String? = nil, createdAt: String? = nil) {
            self.ref = ref
            self.createdAt = createdAt
        }
    }
}
