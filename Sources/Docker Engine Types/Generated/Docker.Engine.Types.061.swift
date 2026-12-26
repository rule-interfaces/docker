import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Storage: Hashable, Sendable, JSON.Coded {
        @Named("RootFS")
        public var rootFS: Docker.Engine.RootFSStorage?

        public init(rootFS: Docker.Engine.RootFSStorage? = nil) {
            self.rootFS = rootFS
        }
    }
}
