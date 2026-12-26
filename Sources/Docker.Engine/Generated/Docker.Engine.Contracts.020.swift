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

extension DockerEngineContracts.API.Images {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Load: Load.Interface, Sendable {
        public protocol Interface {
            func create(_ query: DockerEngineContracts.API.Images.Load.Request.CreateQuery, _ request: [Byte]) async throws(Docker.Engine.Failure)
        }
    }
}

extension DockerEngineContracts.API.Images.Load: HTTP.Interface {}

extension DockerEngineContracts.API.Images.Load.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/images/load"
        HTTP.Query.form(DockerEngineContracts.API.Images.Load.Request.CreateQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets(type: "application", subtype: "x-tar"))
    }
}

extension DockerEngineContracts.API.Images.Load {
    public enum Request {}
}

extension DockerEngineContracts.API.Images.Load.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var quiet: Bool?
        public var platform: [String]?

        public init(quiet: Bool? = nil, platform: [String]? = nil) {
            self.quiet = quiet
            self.platform = platform
        }
    }
}
