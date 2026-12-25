import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Runtime: Hashable, Sendable, JSON.Coded {
        public var path: String?
        @Named("runtimeArgs")
        public var runtimeArgs: [String]?
        public var status: [String: String]?

        public init(path: String? = nil, runtimeArgs: [String]? = nil, status: [String: String]? = nil) {
            self.path = path
            self.runtimeArgs = runtimeArgs
            self.status = status
        }
    }
}
