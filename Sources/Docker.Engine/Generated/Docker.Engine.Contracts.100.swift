public import Docker_Engine_Types
public import HTTP
public import HTTP_Router_Stream

extension Docker.Engine.Path {
    public struct Events: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path {
    public var events: Docker.Engine.Path.Events { .init(contract: contract) }
}

extension Docker.Engine.Path.Events {
    public func get(since: String? = nil, until: String? = nil, filters: String? = nil) async throws(Docker.Engine.Failure) -> Docker.Engine.EventMessage {
        try await self.contract.events.get(DockerEngineContracts.API.Events.Request.GetQuery(since: since, until: until, filters: filters))
    }

    public func getStream(since: String? = nil, until: String? = nil, filters: String? = nil) async throws(Docker.Engine.Failure) -> HTTP.Stream<Docker.Engine.EventMessage, Docker.Engine.Failure> {
        try await self.contract.events.getStream(DockerEngineContracts.API.Events.Request.GetQuery(since: since, until: until, filters: filters))
    }
}
