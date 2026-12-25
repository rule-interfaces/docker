public import Byte

extension Docker.Engine.Path {
    public struct Services: Sendable {
        let contract: Docker.Engine.API
        public var create: Docker.Engine.Path.Services.Create { .init(contract: contract) }
        public func callAsFunction(_ id: String) -> Docker.Engine.Path.Services.Item { .init(contract: contract, id: id) }
        public func list(filters: String? = nil, status: Bool? = nil) async throws(Docker.Engine.Failure) -> [Docker.Engine.Service] {
            try await self.contract.services.list(Docker.Engine.API.Services.Request.ListQuery(filters: filters, status: status))
        }

        public struct Create: Sendable {
            let contract: Docker.Engine.API
            public func create(
                _ headers: Docker.Engine.API.Services.Create.Request.CreateHeaders,
                _ request: Docker.Engine.API.Services.Create.Request.Create
            ) async throws(Docker.Engine.Failure) -> Docker.Engine.ServiceCreateResponse { try await self.contract.services.create.create(headers, request) }
        }

        public struct Item: Sendable {
            let contract: Docker.Engine.API
            let id: String
            public var logs: Docker.Engine.Path.Services.Item.Logs { .init(contract: contract, id: id) }
            public func get(insertDefaults: Bool? = nil) async throws(Docker.Engine.Failure) -> Docker.Engine.Service {
                try await self.contract.services.get(id: self.id, Docker.Engine.API.Services.Request.GetQuery(insertDefaults: insertDefaults))
            }
            public func delete() async throws(Docker.Engine.Failure) { try await self.contract.services.delete(id: self.id) }
            public func update(
                _ query: Docker.Engine.API.Services.Request.UpdateQuery,
                _ headers: Docker.Engine.API.Services.Request.UpdateHeaders,
                _ request: Docker.Engine.API.Services.Request.Update
            ) async throws(Docker.Engine.Failure) -> Docker.Engine.ServiceUpdateResponse { try await self.contract.services.update(id: self.id, query, headers, request) }

            public struct Logs: Sendable {
                let contract: Docker.Engine.API
                let id: String
                public func get(
                    details: Bool? = nil,
                    follow: Bool? = nil,
                    stdout: Bool? = nil,
                    stderr: Bool? = nil,
                    since: Int64? = nil,
                    timestamps: Bool? = nil,
                    tail: String? = nil
                ) async throws(Docker.Engine.Failure) -> [Byte] {
                    try await self.contract.services.logs.get(
                        id: self.id,
                        Docker.Engine.API.Services.Logs.Request.GetQuery(details: details, follow: follow, stdout: stdout, stderr: stderr, since: since, timestamps: timestamps, tail: tail)
                    )
                }
            }
        }
    }
}
