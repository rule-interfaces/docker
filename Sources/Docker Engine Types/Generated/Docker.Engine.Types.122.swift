import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PeerNode: Hashable, Sendable, JSON.Coded {
        @Named("NodeID")
        public var nodeId: String?
        @Named("Addr")
        public var addr: String?

        public init(nodeId: String? = nil, addr: String? = nil) {
            self.nodeId = nodeId
            self.addr = addr
        }
    }
}
