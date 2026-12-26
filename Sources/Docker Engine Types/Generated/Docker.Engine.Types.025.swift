import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventMessage: Hashable, Sendable, JSON.Coded {
        @Named("Type")
        public var type: Docker.Engine.EventMessage.TypeValue?
        @Named("Action")
        public var action: String?
        @Named("Actor")
        public var actor: Docker.Engine.EventActor?
        public var scope: Docker.Engine.EventMessage.Scope?
        public var time: Int64?
        @Named("timeNano")
        public var timeNano: Int64?

        public init(
            type: Docker.Engine.EventMessage.TypeValue? = nil,
            action: String? = nil,
            actor: Docker.Engine.EventActor? = nil,
            scope: Docker.Engine.EventMessage.Scope? = nil,
            time: Int64? = nil,
            timeNano: Int64? = nil
        ) {
            self.type = type
            self.action = action
            self.actor = actor
            self.scope = scope
            self.time = time
            self.timeNano = timeNano
        }
    }
}

extension Docker.Engine.EventMessage.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "builder": .builder
            case "config": .config
            case "container": .container
            case "daemon": .daemon
            case "image": .image
            case "network": .network
            case "node": .node
            case "plugin": .plugin
            case "secret": .secret
            case "service": .service
            case "volume": .volume
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .builder: "builder"
        case .config: "config"
        case .container: "container"
        case .daemon: "daemon"
        case .image: "image"
        case .network: "network"
        case .node: "node"
        case .plugin: "plugin"
        case .secret: "secret"
        case .service: "service"
        case .volume: "volume"
        case .other(let value): value
        }
    }
}

extension Docker.Engine.EventMessage.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "local": .local
            case "swarm": .swarm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .local: "local"
        case .swarm: "swarm"
        case .other(let value): value
        }
    }
}

extension Docker.Engine.EventMessage {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case builder
        case config
        case container
        case daemon
        case image
        case network
        case node
        case plugin
        case secret
        case service
        case volume
        case other(String)
    }
}

extension Docker.Engine.EventMessage {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case local
        case swarm
        case other(String)
    }
}
