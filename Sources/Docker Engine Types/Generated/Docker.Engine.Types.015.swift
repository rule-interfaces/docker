import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerWaitResponse: Hashable, Sendable, JSON.Coded {
        @Named("StatusCode")
        public var statusCode: Int64
        @Named("Error")
        public var error: Docker.Engine.ContainerWaitExitError?

        public init(statusCode: Int64, error: Docker.Engine.ContainerWaitExitError? = nil) {
            self.statusCode = statusCode
            self.error = error
        }
    }
}
