import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventActor: Hashable, Sendable, JSON.Coded {
        @Named("ID")
        public var id: String?
        @Named("Attributes")
        public var attributes: [String: String]?

        public init(id: String? = nil, attributes: [String: String]? = nil) {
            self.id = id
            self.attributes = attributes
        }
    }
}
