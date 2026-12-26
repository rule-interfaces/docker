public import Byte
public import Docker_Engine_Types
public import HTTP
public import HTTP_Router_Reply

extension Docker.Engine.Path.Containers.Item {
    public struct Archive: Sendable {
        package let contract: DockerEngineContracts.API
        package let id: String
    }
}

extension Docker.Engine.Path.Containers.Item {
    public var archive: Docker.Engine.Path.Containers.Item.Archive { .init(contract: contract, id: id) }
}

extension Docker.Engine.Path.Containers.Item.Archive {
    public func get(path: String) async throws(Docker.Engine.Failure) {
        try await self.contract.containers.archive.get(id: self.id, DockerEngineContracts.API.Containers.Archive.Request.GetQuery(path: path))
    }

    public func replace(_ query: DockerEngineContracts.API.Containers.Archive.Request.ReplaceQuery, _ request: [Byte]) async throws(Docker.Engine.Failure) {
        try await self.contract.containers.archive.replace(id: self.id, query, request)
    }

    public func head(path: String) async throws(Docker.Engine.Failure) {
        _ = try await self.contract.containers.archive.head(id: self.id, DockerEngineContracts.API.Containers.Archive.Request.HeadQuery(path: path))
    }

    public func headReply(path: String) async throws(Docker.Engine.Failure) -> HTTP.Reply.Message<DockerEngineContracts.API.Containers.Archive.Reply.HeadHeaders, HTTP.Reply.Nothing> {
        try await self.contract.containers.archive.head(id: self.id, DockerEngineContracts.API.Containers.Archive.Request.HeadQuery(path: path))
    }
}
