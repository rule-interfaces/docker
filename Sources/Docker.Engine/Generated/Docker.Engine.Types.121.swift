import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PeerNode: Hashable, Sendable, JSON.Coded {
        @Named("NodeID")
        public var nodeID: String?
        @Named("Addr")
        public var addr: String?

        public init(nodeID: String? = nil, addr: String? = nil) {
            self.nodeID = nodeID
            self.addr = addr
        }
    }
}
