import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PeerInfo: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("IP")
        public var iP: String?

        public init(name: String? = nil, iP: String? = nil) {
            self.name = name
            self.iP = iP
        }
    }
}
