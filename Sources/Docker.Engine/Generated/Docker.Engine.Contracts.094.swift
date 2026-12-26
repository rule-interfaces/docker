public import Docker_Engine_Types

extension Docker.Engine.Path.Build {
    public struct Prune: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path.Build {
    public var prune: Docker.Engine.Path.Build.Prune { .init(contract: contract) }
}

extension Docker.Engine.Path.Build.Prune {
    public func create(
        reservedSpace: Int64? = nil,
        maxUsedSpace: Int64? = nil,
        minFreeSpace: Int64? = nil,
        all: Bool? = nil,
        filters: String? = nil
    ) async throws(Docker.Engine.Failure) -> DockerEngineContracts.API.Build.Prune.Reply.Create {
        try await self.contract.build.prune.create(
            DockerEngineContracts.API.Build.Prune.Request.CreateQuery(reservedSpace: reservedSpace, maxUsedSpace: maxUsedSpace, minFreeSpace: minFreeSpace, all: all, filters: filters)
        )
    }
}
