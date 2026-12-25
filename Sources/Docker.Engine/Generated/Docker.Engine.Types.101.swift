import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JoinTokens: Hashable, Sendable, JSON.Coded {
        @Named("Worker")
        public var worker: String?
        @Named("Manager")
        public var manager: String?

        public init(worker: String? = nil, manager: String? = nil) {
            self.worker = worker
            self.manager = manager
        }
    }
}
