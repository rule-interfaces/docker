import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerStatus: Hashable, Sendable, JSON.Coded {
        @Named("ContainerID")
        public var containerId: String?
        @Named("PID")
        public var pid: Int64?
        @Named("ExitCode")
        public var exitCode: Int64?

        public init(containerId: String? = nil, pid: Int64? = nil, exitCode: Int64? = nil) {
            self.containerId = containerId
            self.pid = pid
            self.exitCode = exitCode
        }
    }
}
