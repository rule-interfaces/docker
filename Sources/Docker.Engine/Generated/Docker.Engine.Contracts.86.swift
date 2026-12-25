extension Docker.Engine.Path {
    public struct Configs: Sendable {
        let contract: Docker.Engine.API
        public var create: Docker.Engine.Path.Configs.Create { .init(contract: contract) }
        public func callAsFunction(_ id: String) -> Docker.Engine.Path.Configs.Item { .init(contract: contract, id: id) }
        public func list(filters: String? = nil) async throws(Docker.Engine.Failure) -> [Docker.Engine.Config] {
            try await self.contract.configs.list(Docker.Engine.API.Configs.Request.ListQuery(filters: filters))
        }

        public struct Create: Sendable {
            let contract: Docker.Engine.API
            public func create(
                name: String? = nil,
                labels: [String: String]? = nil,
                data: String? = nil,
                templating: Docker.Engine.Driver? = nil
            ) async throws(Docker.Engine.Failure) -> Docker.Engine.IDResponse {
                try await self.contract.configs.create.create(Docker.Engine.API.Configs.Create.Request.Create(name: name, labels: labels, data: data, templating: templating))
            }
        }

        public struct Item: Sendable {
            let contract: Docker.Engine.API
            let id: String
            public func get() async throws(Docker.Engine.Failure) -> Docker.Engine.Config { try await self.contract.configs.get(id: self.id) }
            public func delete() async throws(Docker.Engine.Failure) { try await self.contract.configs.delete(id: self.id) }
            public func update(_ query: Docker.Engine.API.Configs.Request.UpdateQuery, _ request: Docker.Engine.API.Configs.Request.Update) async throws(Docker.Engine.Failure) {
                try await self.contract.configs.update(id: self.id, query, request)
            }
        }
    }
}
