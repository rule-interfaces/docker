extension Docker.Engine.Path {
    public struct Nodes: Sendable {
        let contract: Docker.Engine.API
        public func callAsFunction(_ id: String) -> Docker.Engine.Path.Nodes.Item { .init(contract: contract, id: id) }
        public func list(filters: String? = nil) async throws(Docker.Engine.Failure) -> [Docker.Engine.Node] {
            try await self.contract.nodes.list(Docker.Engine.API.Nodes.Request.ListQuery(filters: filters))
        }

        public struct Item: Sendable {
            let contract: Docker.Engine.API
            let id: String
            public func get() async throws(Docker.Engine.Failure) -> Docker.Engine.Node { try await self.contract.nodes.get(id: self.id) }
            public func delete(force: Bool? = nil) async throws(Docker.Engine.Failure) { try await self.contract.nodes.delete(id: self.id, Docker.Engine.API.Nodes.Request.DeleteQuery(force: force)) }
            public func update(_ query: Docker.Engine.API.Nodes.Request.UpdateQuery, _ request: Docker.Engine.API.Nodes.Request.Update) async throws(Docker.Engine.Failure) {
                try await self.contract.nodes.update(id: self.id, query, request)
            }
        }
    }
}
