import Coder_Macros
public import Docker_Engine_Types
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface

extension DockerEngineContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ping: Ping.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Docker.Engine.Failure) -> HTTP.Reply.Message<DockerEngineContracts.API.Ping.Reply.GetHeaders, String>
            func head() async throws(Docker.Engine.Failure) -> HTTP.Reply.Message<DockerEngineContracts.API.Ping.Reply.HeadHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension DockerEngineContracts.API.Ping: HTTP.Interface {}

extension DockerEngineContracts.API.Ping.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/_ping"
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DockerEngineContracts.API.Ping.Reply.GetHeaders>, HTTP.Reply.Text>, Docker.Engine.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DockerEngineContracts.API.Ping.Reply.GetHeaders.self), HTTP.Reply.Text()), or: Docker.Engine.Failure.refusal)
    }
}

extension DockerEngineContracts.API.Ping.Head: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .head
        "v1.56/_ping"
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, DockerEngineContracts.API.Ping.Reply.HeadHeaders>, HTTP.Reply.Nothing>, Docker.Engine.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(DockerEngineContracts.API.Ping.Reply.HeadHeaders.self), HTTP.Reply.Nothing()), or: Docker.Engine.Failure.refusal)
    }
}

extension DockerEngineContracts.API.Ping {
    public enum Reply {}
}

extension DockerEngineContracts.API.Ping.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var builderVersion: String?
        public var dockerExperimental: Bool?
        public var swarm: DockerEngineContracts.API.Ping.Reply.GetHeaders.Values.Swarm?
        public var cacheControl: String?
        public var pragma: String?

        public init(
            apiVersion: String? = nil,
            builderVersion: String? = nil,
            dockerExperimental: Bool? = nil,
            swarm: DockerEngineContracts.API.Ping.Reply.GetHeaders.Values.Swarm? = nil,
            cacheControl: String? = nil,
            pragma: String? = nil
        ) {
            self.apiVersion = apiVersion
            self.builderVersion = builderVersion
            self.dockerExperimental = dockerExperimental
            self.swarm = swarm
            self.cacheControl = cacheControl
            self.pragma = pragma
        }
    }
}

extension DockerEngineContracts.API.Ping.Reply {
    public struct HeadHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var apiVersion: String?
        public var builderVersion: String?
        public var dockerExperimental: Bool?
        public var swarm: DockerEngineContracts.API.Ping.Reply.HeadHeaders.Values.Swarm?
        public var cacheControl: String?
        public var pragma: String?

        public init(
            apiVersion: String? = nil,
            builderVersion: String? = nil,
            dockerExperimental: Bool? = nil,
            swarm: DockerEngineContracts.API.Ping.Reply.HeadHeaders.Values.Swarm? = nil,
            cacheControl: String? = nil,
            pragma: String? = nil
        ) {
            self.apiVersion = apiVersion
            self.builderVersion = builderVersion
            self.dockerExperimental = dockerExperimental
            self.swarm = swarm
            self.cacheControl = cacheControl
            self.pragma = pragma
        }
    }
}

extension DockerEngineContracts.API.Ping.Reply.GetHeaders.Values.Swarm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inactive": .inactive
            case "pending": .pending
            case "error": .error
            case "locked": .locked
            case "active/worker": .activeWorker
            case "active/manager": .activeManager
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inactive: "inactive"
        case .pending: "pending"
        case .error: "error"
        case .locked: "locked"
        case .activeWorker: "active/worker"
        case .activeManager: "active/manager"
        case .other(let value): value
        }
    }
}

extension DockerEngineContracts.API.Ping.Reply.GetHeaders.Values {
    public enum Swarm: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case inactive
        case pending
        case error
        case locked
        case activeWorker
        case activeManager
        case other(String)
    }
}

extension DockerEngineContracts.API.Ping.Reply.GetHeaders {
    public static var names: [String] { ["Api-Version", "Builder-Version", "Docker-Experimental", "Swarm", "Cache-Control", "Pragma"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            apiVersion: values.apiVersion,
            builderVersion: values.builderVersion,
            dockerExperimental: values.dockerExperimental,
            swarm: values.swarm,
            cacheControl: values.cacheControl,
            pragma: values.pragma
        )
    }

    public var values: Values { .init(apiVersion: apiVersion, builderVersion: builderVersion, dockerExperimental: dockerExperimental, swarm: swarm, cacheControl: cacheControl, pragma: pragma) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DockerEngineContracts.API.Ping.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Api-Version")
        public var apiVersion: String?
        @Named("Builder-Version")
        public var builderVersion: String?
        @Named("Docker-Experimental")
        public var dockerExperimental: Bool?
        @Named("Swarm")
        public var swarm: DockerEngineContracts.API.Ping.Reply.GetHeaders.Values.Swarm?
        @Named("Cache-Control")
        public var cacheControl: String?
        @Named("Pragma")
        public var pragma: String?

        public init(
            apiVersion: String? = nil,
            builderVersion: String? = nil,
            dockerExperimental: Bool? = nil,
            swarm: DockerEngineContracts.API.Ping.Reply.GetHeaders.Values.Swarm? = nil,
            cacheControl: String? = nil,
            pragma: String? = nil
        ) {
            self.apiVersion = apiVersion
            self.builderVersion = builderVersion
            self.dockerExperimental = dockerExperimental
            self.swarm = swarm
            self.cacheControl = cacheControl
            self.pragma = pragma
        }
    }
}

extension DockerEngineContracts.API.Ping.Reply.HeadHeaders.Values.Swarm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inactive": .inactive
            case "pending": .pending
            case "error": .error
            case "locked": .locked
            case "active/worker": .activeWorker
            case "active/manager": .activeManager
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inactive: "inactive"
        case .pending: "pending"
        case .error: "error"
        case .locked: "locked"
        case .activeWorker: "active/worker"
        case .activeManager: "active/manager"
        case .other(let value): value
        }
    }
}

extension DockerEngineContracts.API.Ping.Reply.HeadHeaders.Values {
    public enum Swarm: Hashable, Sendable, Form.Coded, RawRepresentable, CustomStringConvertible {
        case inactive
        case pending
        case error
        case locked
        case activeWorker
        case activeManager
        case other(String)
    }
}

extension DockerEngineContracts.API.Ping.Reply.HeadHeaders {
    public static var names: [String] { ["Api-Version", "Builder-Version", "Docker-Experimental", "Swarm", "Cache-Control", "Pragma"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            apiVersion: values.apiVersion,
            builderVersion: values.builderVersion,
            dockerExperimental: values.dockerExperimental,
            swarm: values.swarm,
            cacheControl: values.cacheControl,
            pragma: values.pragma
        )
    }

    public var values: Values { .init(apiVersion: apiVersion, builderVersion: builderVersion, dockerExperimental: dockerExperimental, swarm: swarm, cacheControl: cacheControl, pragma: pragma) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension DockerEngineContracts.API.Ping.Reply.HeadHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Api-Version")
        public var apiVersion: String?
        @Named("Builder-Version")
        public var builderVersion: String?
        @Named("Docker-Experimental")
        public var dockerExperimental: Bool?
        @Named("Swarm")
        public var swarm: DockerEngineContracts.API.Ping.Reply.HeadHeaders.Values.Swarm?
        @Named("Cache-Control")
        public var cacheControl: String?
        @Named("Pragma")
        public var pragma: String?

        public init(
            apiVersion: String? = nil,
            builderVersion: String? = nil,
            dockerExperimental: Bool? = nil,
            swarm: DockerEngineContracts.API.Ping.Reply.HeadHeaders.Values.Swarm? = nil,
            cacheControl: String? = nil,
            pragma: String? = nil
        ) {
            self.apiVersion = apiVersion
            self.builderVersion = builderVersion
            self.dockerExperimental = dockerExperimental
            self.swarm = swarm
            self.cacheControl = cacheControl
            self.pragma = pragma
        }
    }
}
