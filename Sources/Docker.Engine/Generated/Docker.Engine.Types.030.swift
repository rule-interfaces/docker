public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProcessConfig: Hashable, Sendable, JSON.Coded {
        public var privileged: Bool?
        public var user: String?
        public var tty: Bool?
        public var entrypoint: String?
        public var arguments: [String]?

        public init(privileged: Bool? = nil, user: String? = nil, tty: Bool? = nil, entrypoint: String? = nil, arguments: [String]? = nil) {
            self.privileged = privileged
            self.user = user
            self.tty = tty
            self.entrypoint = entrypoint
            self.arguments = arguments
        }
    }
}
