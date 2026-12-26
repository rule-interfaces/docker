public import Byte
public import Docker_Engine_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension DockerEngineContracts.API.Plugins {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Create: Create.Interface, Sendable {
        public protocol Interface {
            func create(_ query: DockerEngineContracts.API.Plugins.Create.Request.CreateQuery, _ request: [Byte]) async throws(Docker.Engine.Failure)
        }
    }
}

extension DockerEngineContracts.API.Plugins.Create: HTTP.Interface {}

extension DockerEngineContracts.API.Plugins.Create.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/plugins/create"
        HTTP.Query.form(DockerEngineContracts.API.Plugins.Create.Request.CreateQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets(type: "application", subtype: "x-tar"))
    }
}

extension DockerEngineContracts.API.Plugins.Create {
    public enum Request {}
}

extension DockerEngineContracts.API.Plugins.Create.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}
