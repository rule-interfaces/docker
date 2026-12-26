public import Byte
public import Docker_Engine_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension DockerEngineContracts.API.Images {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Get: Get.Interface, Sendable {
        public protocol Interface {
            func get(name: String, _ query: DockerEngineContracts.API.Images.Get.Request.GetNameQuery) async throws(Docker.Engine.Failure) -> [Byte]
            func get(_ query: DockerEngineContracts.API.Images.Get.Request.GetQuery) async throws(Docker.Engine.Failure) -> [Byte]
        }
    }
}

extension DockerEngineContracts.API.Images.Get: HTTP.Interface {}

extension DockerEngineContracts.API.Images.Get.GetName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/images"
        \.name
        "get"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/x-tar"))
        HTTP.Query.form(DockerEngineContracts.API.Images.Get.Request.GetNameQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Docker.Engine.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "application", subtype: "x-tar"), or: Docker.Engine.Failure.refusal)
    }
}

extension DockerEngineContracts.API.Images.Get.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/images/get"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/x-tar"))
        HTTP.Query.form(DockerEngineContracts.API.Images.Get.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Docker.Engine.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "application", subtype: "x-tar"), or: Docker.Engine.Failure.refusal)
    }
}

extension DockerEngineContracts.API.Images.Get {
    public enum Request {}
}

extension DockerEngineContracts.API.Images.Get.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetNameQuery: Hashable, Sendable, Form.Coded {
        public var platform: [String]?

        public init(platform: [String]? = nil) {
            self.platform = platform
        }
    }
}

extension DockerEngineContracts.API.Images.Get.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var names: [String]?
        public var platform: [String]?

        public init(names: [String]? = nil, platform: [String]? = nil) {
            self.names = names
            self.platform = platform
        }
    }
}
