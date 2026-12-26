public import Docker_Engine_Types
public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension DockerEngineContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Session: Session.Interface, Sendable {
        public protocol Interface {
            func create() async throws(Docker.Engine.Failure)
        }
    }
}

extension DockerEngineContracts.API.Session: HTTP.Interface {}

extension DockerEngineContracts.API.Session.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/session"
    }
}
