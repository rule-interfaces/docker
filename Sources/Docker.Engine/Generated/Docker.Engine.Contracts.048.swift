public import Docker_Engine_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension DockerEngineContracts.API.Swarm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Leave: Leave.Interface, Sendable {
        public protocol Interface {
            func create(_ query: DockerEngineContracts.API.Swarm.Leave.Request.CreateQuery) async throws(Docker.Engine.Failure)
        }
    }
}

extension DockerEngineContracts.API.Swarm.Leave: HTTP.Interface {}

extension DockerEngineContracts.API.Swarm.Leave.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/swarm/leave"
        HTTP.Query.form(DockerEngineContracts.API.Swarm.Leave.Request.CreateQuery.self)
    }
}

extension DockerEngineContracts.API.Swarm.Leave {
    public enum Request {}
}

extension DockerEngineContracts.API.Swarm.Leave.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var force: Bool?

        public init(force: Bool? = nil) {
            self.force = force
        }
    }
}
