import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerCreateResponse: Hashable, Sendable, JSON.Coded {
        @Named("Id")
        public var id: String
        @Named("Warnings")
        public var warnings: [String]

        public init(id: String, warnings: [String]) {
            self.id = id
            self.warnings = warnings
        }
    }
}
