import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageHistoryResponseItem: Hashable, Sendable, JSON.Coded {
        @Named("Id")
        public var id: String
        @Named("Created")
        public var created: Int64
        @Named("CreatedBy")
        public var createdBy: String
        @Named("Tags")
        public var tags: [String]
        @Named("Size")
        public var size: Int64
        @Named("Comment")
        public var comment: String

        public init(id: String, created: Int64, createdBy: String, tags: [String], size: Int64, comment: String) {
            self.id = id
            self.created = created
            self.createdBy = createdBy
            self.tags = tags
            self.size = size
            self.comment = comment
        }
    }
}
