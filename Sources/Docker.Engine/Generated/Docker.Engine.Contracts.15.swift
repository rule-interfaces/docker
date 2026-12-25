public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension Docker.Engine.API.Images {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attestations: Attestations.Interface, Sendable {
        public protocol Interface {
            func list(name: String, _ query: Docker.Engine.API.Images.Attestations.Request.ListQuery) async throws(Docker.Engine.Failure) -> [Docker.Engine.AttestationStatement]
        }
    }
}

extension Docker.Engine.API.Images.Attestations: HTTP.Interface {}

extension Docker.Engine.API.Images.Attestations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/images"
        \.name
        "attestations"
        HTTP.Query.form(Docker.Engine.API.Images.Attestations.Request.ListQuery.self)
    }
}

extension Docker.Engine.API.Images.Attestations {
    public enum Request {}
}

extension Docker.Engine.API.Images.Attestations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var platform: [String]?
        public var type: [String]?
        public var statement: Bool?

        public init(platform: [String]? = nil, type: [String]? = nil, statement: Bool? = nil) {
            self.platform = platform
            self.type = type
            self.statement = statement
        }
    }
}
