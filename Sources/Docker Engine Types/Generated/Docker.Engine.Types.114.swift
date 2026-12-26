import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RootFSStorage: Hashable, Sendable, JSON.Coded {
        @Named("Snapshot")
        public var snapshot: Docker.Engine.RootFSStorageSnapshot?

        public init(snapshot: Docker.Engine.RootFSStorageSnapshot? = nil) {
            self.snapshot = snapshot
        }
    }
}
