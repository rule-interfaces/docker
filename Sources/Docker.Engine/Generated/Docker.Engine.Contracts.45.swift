import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Docker.Engine.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Nodes: Nodes.Interface, Sendable {
        public protocol Interface {
            func list(_ query: Docker.Engine.API.Nodes.Request.ListQuery) async throws(Docker.Engine.Failure) -> [Docker.Engine.Node]
            func get(id: String) async throws(Docker.Engine.Failure) -> Docker.Engine.Node
            func delete(id: String, _ query: Docker.Engine.API.Nodes.Request.DeleteQuery) async throws(Docker.Engine.Failure)
            func update(id: String, _ query: Docker.Engine.API.Nodes.Request.UpdateQuery, _ request: Docker.Engine.API.Nodes.Request.Update) async throws(Docker.Engine.Failure)
        }
    }
}

extension Docker.Engine.API.Nodes: HTTP.Interface {}

extension Docker.Engine.API.Nodes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/nodes"
        HTTP.Query.form(Docker.Engine.API.Nodes.Request.ListQuery.self)
    }
}

extension Docker.Engine.API.Nodes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/nodes"
        \.id
    }
}

extension Docker.Engine.API.Nodes.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1.56/nodes"
        \.id
        HTTP.Query.form(Docker.Engine.API.Nodes.Request.DeleteQuery.self)
    }
}

extension Docker.Engine.API.Nodes.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/nodes"
        \.id
        "update"
        HTTP.Query.form(Docker.Engine.API.Nodes.Request.UpdateQuery.self)
        HTTP.Body.json(Docker.Engine.API.Nodes.Request.Update.self)
    }
}

extension Docker.Engine.API.Nodes {
    public enum Request {}
}

extension Docker.Engine.API.Nodes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filters: String?

        public init(filters: String? = nil) {
            self.filters = filters
        }
    }
}

extension Docker.Engine.API.Nodes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var force: Bool?

        public init(force: Bool? = nil) {
            self.force = force
        }
    }
}

extension Docker.Engine.API.Nodes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var version: Int64

        public init(version: Int64) {
            self.version = version
        }
    }
}

extension Docker.Engine.API.Nodes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("Labels")
        public var labels: [String: String]?
        @Named("Role")
        public var role: Docker.Engine.API.Nodes.Request.Update.Role?
        @Named("Availability")
        public var availability: Docker.Engine.API.Nodes.Request.Update.Availability?

        public init(
            name: String? = nil,
            labels: [String: String]? = nil,
            role: Docker.Engine.API.Nodes.Request.Update.Role? = nil,
            availability: Docker.Engine.API.Nodes.Request.Update.Availability? = nil
        ) {
            self.name = name
            self.labels = labels
            self.role = role
            self.availability = availability
        }
    }
}

extension Docker.Engine.API.Nodes.Request.Update {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case worker
        case manager
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "worker": .worker
                case "manager": .manager
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .worker: "worker"
            case .manager: "manager"
            case .other(let value): value
            }
        }
    }
}

extension Docker.Engine.API.Nodes.Request.Update {
    public enum Availability: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case active
        case pause
        case drain
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "active": .active
                case "pause": .pause
                case "drain": .drain
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .active: "active"
            case .pause: "pause"
            case .drain: "drain"
            case .other(let value): value
            }
        }
    }
}
