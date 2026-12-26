import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageDeleteResponseItem: Hashable, Sendable, JSON.Coded {
        @Named("Untagged")
        public var untagged: String?
        @Named("Deleted")
        public var deleted: String?

        public init(untagged: String? = nil, deleted: String? = nil) {
            self.untagged = untagged
            self.deleted = deleted
        }
    }
}
