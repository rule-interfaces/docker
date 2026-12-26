public import Docker_Engine_Types

extension Docker.Engine.Path {
    public struct Nodes: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path {
    public var nodes: Docker.Engine.Path.Nodes { .init(contract: contract) }
}

extension Docker.Engine.Path.Nodes {
    public func list(filters: String? = nil) async throws(Docker.Engine.Failure) -> [Docker.Engine.Node] {
        try await self.contract.nodes.list(DockerEngineContracts.API.Nodes.Request.ListQuery(filters: filters))
    }
}
