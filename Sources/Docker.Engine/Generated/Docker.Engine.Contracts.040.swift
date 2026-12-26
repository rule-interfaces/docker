public import Docker_Engine_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension DockerEngineContracts.API.Plugins {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Privileges: Privileges.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DockerEngineContracts.API.Plugins.Privileges.Request.ListQuery) async throws(Docker.Engine.Failure) -> [Docker.Engine.PluginPrivilege]
        }
    }
}

extension DockerEngineContracts.API.Plugins.Privileges: HTTP.Interface {}

extension DockerEngineContracts.API.Plugins.Privileges.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/plugins/privileges"
        HTTP.Query.form(DockerEngineContracts.API.Plugins.Privileges.Request.ListQuery.self)
    }
}

extension DockerEngineContracts.API.Plugins.Privileges {
    public enum Request {}
}

extension DockerEngineContracts.API.Plugins.Privileges.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var remote: String

        public init(remote: String) {
            self.remote = remote
        }
    }
}
