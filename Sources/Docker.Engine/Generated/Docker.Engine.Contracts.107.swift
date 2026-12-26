public import Docker_Engine_Types

extension Docker.Engine.Path.Volumes {
    public struct Create: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path.Volumes {
    public var create: Docker.Engine.Path.Volumes.Create { .init(contract: contract) }
}

extension Docker.Engine.Path.Volumes.Create {
    public func create(
        name: String? = nil,
        driver: String? = nil,
        driverOpts: [String: String]? = nil,
        labels: [String: String]? = nil,
        clusterVolumeSpec: Docker.Engine.ClusterVolumeSpec? = nil
    ) async throws(Docker.Engine.Failure) -> Docker.Engine.Volume {
        try await self.contract.volumes.create.create(
            DockerEngineContracts.API.Volumes.Create.Request.Create(name: name, driver: driver, driverOpts: driverOpts, labels: labels, clusterVolumeSpec: clusterVolumeSpec)
        )
    }
}
