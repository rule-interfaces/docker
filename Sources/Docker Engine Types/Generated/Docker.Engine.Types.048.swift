import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceCreateResponse: Hashable, Sendable, JSON.Coded {
        @Named("ID")
        public var iD: String?
        @Named("Warnings")
        public var warnings: [String]?

        public init(iD: String? = nil, warnings: [String]? = nil) {
            self.iD = iD
            self.warnings = warnings
        }
    }
}
