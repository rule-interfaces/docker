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
        ipam: Docker.Engine.IPAM? = nil,
        enableIpv4: Bool? = nil,
        enableIpv6: Bool? = nil,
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
                ipam: ipam,
                enableIpv4: enableIpv4,
                enableIpv6: enableIpv6,
                options: options,
                labels: labels
            )
        )
    }
}
