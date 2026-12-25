public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension Docker.Engine.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ping: Ping.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Docker.Engine.Failure) -> String
            func head() async throws(Docker.Engine.Failure)
        }
    }
}

extension Docker.Engine.API.Ping: HTTP.Interface {}

extension Docker.Engine.API.Ping.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/_ping"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Docker.Engine.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Docker.Engine.Failure.refusal)
    }
}

extension Docker.Engine.API.Ping.Head: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .head
        "v1.56/_ping"
    }
}
