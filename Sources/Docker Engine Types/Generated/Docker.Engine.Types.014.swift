import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerUpdateResponse: Hashable, Sendable, JSON.Coded {
        @Named("Warnings")
        public var warnings: [String]?

        public init(warnings: [String]? = nil) {
            self.warnings = warnings
        }
    }
}
