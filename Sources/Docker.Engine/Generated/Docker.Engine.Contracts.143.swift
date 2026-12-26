public import Docker_Engine_Types

extension Docker.Engine.Path.Distribution {
    public struct Item: Sendable {
        package let contract: DockerEngineContracts.API
        package let name: String
    }
}

extension Docker.Engine.Path.Distribution {
    public func callAsFunction(_ name: String) -> Docker.Engine.Path.Distribution.Item { .init(contract: contract, name: name) }
}
