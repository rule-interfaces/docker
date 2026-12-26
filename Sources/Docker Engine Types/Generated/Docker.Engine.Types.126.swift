import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerStatus: Hashable, Sendable, JSON.Coded {
        @Named("ContainerID")
        public var containerID: String?
        @Named("PID")
        public var pID: Int64?
        @Named("ExitCode")
        public var exitCode: Int64?

        public init(containerID: String? = nil, pID: Int64? = nil, exitCode: Int64? = nil) {
            self.containerID = containerID
            self.pID = pID
            self.exitCode = exitCode
        }
    }
}
