public import Docker_Engine_Types

extension Docker.Engine {
    public struct Path: Sendable {
        package let contract: DockerEngineContracts.API

        public init(_ api: DockerEngineContracts.API) { contract = api }
    }
}
