extension Docker.Engine.Path {
    public struct Networks: Sendable {
        let contract: Docker.Engine.API
        public var create: Docker.Engine.Path.Networks.Create { .init(contract: contract) }
        public var prune: Docker.Engine.Path.Networks.Prune { .init(contract: contract) }
        public func callAsFunction(_ id: String) -> Docker.Engine.Path.Networks.Item { .init(contract: contract, id: id) }
        public func list(filters: String? = nil) async throws(Docker.Engine.Failure) -> [Docker.Engine.NetworkSummary] {
            try await self.contract.networks.list(Docker.Engine.API.Networks.Request.ListQuery(filters: filters))
        }

        public struct Create: Sendable {
            let contract: Docker.Engine.API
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
                    Docker.Engine.API.Networks.Create.Request.Create(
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

        public struct Prune: Sendable {
            let contract: Docker.Engine.API
            public func create(filters: String? = nil) async throws(Docker.Engine.Failure) -> Docker.Engine.API.Networks.Prune.Reply.Create {
                try await self.contract.networks.prune.create(Docker.Engine.API.Networks.Prune.Request.CreateQuery(filters: filters))
            }
        }

        public struct Item: Sendable {
            let contract: Docker.Engine.API
            let id: String
            public func get(verbose: Bool? = nil, scope: String? = nil) async throws(Docker.Engine.Failure) -> Docker.Engine.NetworkInspect {
                try await self.contract.networks.get(id: self.id, Docker.Engine.API.Networks.Request.GetQuery(verbose: verbose, scope: scope))
            }
            public func delete() async throws(Docker.Engine.Failure) { try await self.contract.networks.delete(id: self.id) }
            public func connect(container: String, endpointConfig: Docker.Engine.EndpointSettings? = nil) async throws(Docker.Engine.Failure) {
                try await self.contract.networks.connect(id: self.id, Docker.Engine.API.Networks.Request.Connect(container: container, endpointConfig: endpointConfig))
            }
            public func disconnect(container: String, force: Bool? = nil) async throws(Docker.Engine.Failure) {
                try await self.contract.networks.disconnect(id: self.id, Docker.Engine.API.Networks.Request.Disconnect(container: container, force: force))
            }
        }
    }
}
