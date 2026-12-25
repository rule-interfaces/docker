extension Docker.Engine.Path {
    public struct Secrets: Sendable {
        let contract: Docker.Engine.API
        public var create: Docker.Engine.Path.Secrets.Create { .init(contract: contract) }
        public func callAsFunction(_ id: String) -> Docker.Engine.Path.Secrets.Item { .init(contract: contract, id: id) }
        public func list(filters: String? = nil) async throws(Docker.Engine.Failure) -> [Docker.Engine.Secret] {
            try await self.contract.secrets.list(Docker.Engine.API.Secrets.Request.ListQuery(filters: filters))
        }

        public struct Create: Sendable {
            let contract: Docker.Engine.API
            public func create(
                name: String? = nil,
                labels: [String: String]? = nil,
                data: String? = nil,
                driver: Docker.Engine.Driver? = nil,
                templating: Docker.Engine.Driver? = nil
            ) async throws(Docker.Engine.Failure) -> Docker.Engine.IDResponse {
                try await self.contract.secrets.create.create(Docker.Engine.API.Secrets.Create.Request.Create(name: name, labels: labels, data: data, driver: driver, templating: templating))
            }
        }

        public struct Item: Sendable {
            let contract: Docker.Engine.API
            let id: String
            public func get() async throws(Docker.Engine.Failure) -> Docker.Engine.Secret { try await self.contract.secrets.get(id: self.id) }
            public func delete() async throws(Docker.Engine.Failure) { try await self.contract.secrets.delete(id: self.id) }
            public func update(_ query: Docker.Engine.API.Secrets.Request.UpdateQuery, _ request: Docker.Engine.API.Secrets.Request.Update) async throws(Docker.Engine.Failure) {
                try await self.contract.secrets.update(id: self.id, query, request)
            }
        }
    }
}
