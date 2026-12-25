public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension Docker.Engine.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Session: Session.Interface, Sendable {
        public protocol Interface {
            func create() async throws(Docker.Engine.Failure)
        }
    }
}

extension Docker.Engine.API.Session: HTTP.Interface {}

extension Docker.Engine.API.Session.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/session"
    }
}
