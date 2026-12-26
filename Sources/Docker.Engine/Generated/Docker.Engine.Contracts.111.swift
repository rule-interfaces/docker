public import Docker_Engine_Types

extension Docker.Engine.Path.Networks {
    public struct Create: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path.Networks {
    public var create: Docker.Engine.Path.Networks.Create { .init(contract: contract) }
}

extension Docker.Engine.Path.Networks.Create {
    public func create(
        name: String,
        driver: String? = nil,
        scope: String? = nil,
        internal: Bool? = nil,
        attachable: Bool? = nil,
        ingress: Bool? = nil,
        configOnly: Bool? = nil,
        configFrom: Docker.Engine.ConfigReference? = nil,
        iPAM: Docker.Engine.IPAM? = nil,
        enableIPv4: Bool? = nil,
        enableIPv6: Bool? = nil,
        options: [String: String]? = nil,
        labels: [String: String]? = nil
    ) async throws(Docker.Engine.Failure) -> Docker.Engine.NetworkCreateResponse {
        try await self.contract.networks.create.create(
            DockerEngineContracts.API.Networks.Create.Request.Create(
                name: name,
                driver: driver,
                scope: scope,
                internal: `internal`,
                attachable: attachable,
                ingress: ingress,
                configOnly: configOnly,
                configFrom: configFrom,
                iPAM: iPAM,
                enableIPv4: enableIPv4,
                enableIPv6: enableIPv6,
                options: options,
                labels: labels
            )
        )
    }
}
