public import Byte

extension Docker.Engine.Path {
    public struct Plugins: Sendable {
        let contract: Docker.Engine.API
        public var privileges: Docker.Engine.Path.Plugins.Privileges { .init(contract: contract) }
        public var pull: Docker.Engine.Path.Plugins.Pull { .init(contract: contract) }
        public var create: Docker.Engine.Path.Plugins.Create { .init(contract: contract) }
        public func callAsFunction(_ name: String) -> Docker.Engine.Path.Plugins.Item { .init(contract: contract, name: name) }
        public func list(filters: String? = nil) async throws(Docker.Engine.Failure) -> [Docker.Engine.Plugin] {
            try await self.contract.plugins.list(Docker.Engine.API.Plugins.Request.ListQuery(filters: filters))
        }

        public struct Privileges: Sendable {
            let contract: Docker.Engine.API
            public func list(remote: String) async throws(Docker.Engine.Failure) -> [Docker.Engine.PluginPrivilege] {
                try await self.contract.plugins.privileges.list(Docker.Engine.API.Plugins.Privileges.Request.ListQuery(remote: remote))
            }
        }

        public struct Pull: Sendable {
            let contract: Docker.Engine.API
            public func create(
                _ query: Docker.Engine.API.Plugins.Pull.Request.CreateQuery,
                _ headers: Docker.Engine.API.Plugins.Pull.Request.CreateHeaders,
                _ request: [Docker.Engine.PluginPrivilege]
            ) async throws(Docker.Engine.Failure) { try await self.contract.plugins.pull.create(query, headers, request) }
        }

        public struct Create: Sendable {
            let contract: Docker.Engine.API
            public func create(_ query: Docker.Engine.API.Plugins.Create.Request.CreateQuery, _ request: [Byte]) async throws(Docker.Engine.Failure) {
                try await self.contract.plugins.create.create(query, request)
            }
        }

        public struct Item: Sendable {
            let contract: Docker.Engine.API
            let name: String
            public var json: Docker.Engine.Path.Plugins.Item.Json { .init(contract: contract, name: name) }
            public func delete(force: Bool? = nil) async throws(Docker.Engine.Failure) -> Docker.Engine.Plugin {
                try await self.contract.plugins.delete(name: self.name, Docker.Engine.API.Plugins.Request.DeleteQuery(force: force))
            }
            public func enable(timeout: Int64? = nil) async throws(Docker.Engine.Failure) {
                try await self.contract.plugins.enable(name: self.name, Docker.Engine.API.Plugins.Request.EnableQuery(timeout: timeout))
            }
            public func disable(force: Bool? = nil) async throws(Docker.Engine.Failure) {
                try await self.contract.plugins.disable(name: self.name, Docker.Engine.API.Plugins.Request.DisableQuery(force: force))
            }
            public func upgrade(
                _ query: Docker.Engine.API.Plugins.Request.UpgradeQuery,
                _ headers: Docker.Engine.API.Plugins.Request.UpgradeHeaders,
                _ request: [Docker.Engine.PluginPrivilege]
            ) async throws(Docker.Engine.Failure) { try await self.contract.plugins.upgrade(name: self.name, query, headers, request) }
            public func push() async throws(Docker.Engine.Failure) { try await self.contract.plugins.push(name: self.name) }
            public func set(_ request: [String]) async throws(Docker.Engine.Failure) { try await self.contract.plugins.set(name: self.name, request) }

            public struct Json: Sendable {
                let contract: Docker.Engine.API
                let name: String
                public func get() async throws(Docker.Engine.Failure) -> Docker.Engine.Plugin { try await self.contract.plugins.json.get(name: self.name) }
            }
        }
    }
}
