public import Docker_Engine_Types

extension Docker.Engine.Path {
    public struct Tasks: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path {
    public var tasks: Docker.Engine.Path.Tasks { .init(contract: contract) }
}

extension Docker.Engine.Path.Tasks {
    public func list(filters: String? = nil) async throws(Docker.Engine.Failure) -> [Docker.Engine.Task] {
        try await self.contract.tasks.list(DockerEngineContracts.API.Tasks.Request.ListQuery(filters: filters))
    }
}
