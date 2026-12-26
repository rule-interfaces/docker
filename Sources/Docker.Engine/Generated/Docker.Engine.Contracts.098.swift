public import Docker_Engine_Types
public import HTTP
public import HTTP_Router_Reply

extension Docker.Engine.Path {
    public struct Ping: Sendable {
        package let contract: DockerEngineContracts.API
    }
}

extension Docker.Engine.Path {
    public var ping: Docker.Engine.Path.Ping { .init(contract: contract) }
}

extension Docker.Engine.Path.Ping {
    public func get() async throws(Docker.Engine.Failure) -> String { try await self.contract.ping.get().body }

    public func head() async throws(Docker.Engine.Failure) { _ = try await self.contract.ping.head() }

    public func getReply() async throws(Docker.Engine.Failure) -> HTTP.Reply.Message<DockerEngineContracts.API.Ping.Reply.GetHeaders, String> { try await self.contract.ping.get() }

    public func headReply() async throws(Docker.Engine.Failure) -> HTTP.Reply.Message<DockerEngineContracts.API.Ping.Reply.HeadHeaders, HTTP.Reply.Nothing> { try await self.contract.ping.head() }
}
