import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceCreateResponse: Hashable, Sendable, JSON.Coded {
        @Named("ID")
        public var id: String?
        @Named("Warnings")
        public var warnings: [String]?

        public init(id: String? = nil, warnings: [String]? = nil) {
            self.id = id
            self.warnings = warnings
        }
    }
}
