import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkAttachmentConfig: Hashable, Sendable, JSON.Coded {
        @Named("Target")
        public var target: String?
        @Named("Aliases")
        public var aliases: [String]?
        @Named("DriverOpts")
        public var driverOpts: [String: String]?

        public init(target: String? = nil, aliases: [String]? = nil, driverOpts: [String: String]? = nil) {
            self.target = target
            self.aliases = aliases
            self.driverOpts = driverOpts
        }
    }
}
