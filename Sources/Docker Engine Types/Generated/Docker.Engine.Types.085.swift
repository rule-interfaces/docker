import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventActor: Hashable, Sendable, JSON.Coded {
        @Named("ID")
        public var iD: String?
        @Named("Attributes")
        public var attributes: [String: String]?

        public init(iD: String? = nil, attributes: [String: String]? = nil) {
            self.iD = iD
            self.attributes = attributes
        }
    }
}
