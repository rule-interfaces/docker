public import Byte
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension Docker.Engine.API.Images {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Load: Load.Interface, Sendable {
        public protocol Interface {
            func create(_ query: Docker.Engine.API.Images.Load.Request.CreateQuery, _ request: [Byte]) async throws(Docker.Engine.Failure)
        }
    }
}

extension Docker.Engine.API.Images.Load: HTTP.Interface {}

extension Docker.Engine.API.Images.Load.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/images/load"
        HTTP.Query.form(Docker.Engine.API.Images.Load.Request.CreateQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets(type: "application", subtype: "x-tar"))
    }
}

extension Docker.Engine.API.Images.Load {
    public enum Request {}
}

extension Docker.Engine.API.Images.Load.Request {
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
