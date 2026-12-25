import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttestationStatement: Hashable, Sendable, JSON.Coded {
        @Named("Descriptor")
        public var descriptor: Docker.Engine.OCIDescriptor
        @Named("PredicateType")
        public var predicateType: String
        @Named("Statement")
        public var statement: JSON?

        public init(descriptor: Docker.Engine.OCIDescriptor, predicateType: String, statement: JSON? = nil) {
            self.descriptor = descriptor
            self.predicateType = predicateType
            self.statement = statement
        }
    }
}
