import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkingConfig: Hashable, Sendable, JSON.Coded {
        @Named("EndpointsConfig")
        public var endpointsConfig: [String: Docker.Engine.EndpointSettings]?

        public init(endpointsConfig: [String: Docker.Engine.EndpointSettings]? = nil) {
            self.endpointsConfig = endpointsConfig
        }
    }
}
