import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesystemChange: Hashable, Sendable, JSON.Coded {
        @Named("Path")
        public var path: String
        @Named("Kind")
        public var kind: Int64

        public init(path: String, kind: Int64) {
            self.path = path
            self.kind = kind
        }
    }
}
