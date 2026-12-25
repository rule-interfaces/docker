import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Plugin: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String
        @Named("Enabled")
        public var enabled: Bool
        @Named("Settings")
        public var settings: Docker.Engine.Plugin.Settings
        @Named("Config")
        public var config: Docker.Engine.Plugin.Config
        @Named("Id")
        public var id: String?
        @Named("PluginReference")
        public var pluginReference: String?

        public init(name: String, enabled: Bool, settings: Docker.Engine.Plugin.Settings, config: Docker.Engine.Plugin.Config, id: String? = nil, pluginReference: String? = nil) {
            self.name = name
            self.enabled = enabled
            self.settings = settings
            self.config = config
            self.id = id
            self.pluginReference = pluginReference
        }
    }
}

extension Docker.Engine.Plugin.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InterfaceValue: Hashable, Sendable, JSON.Coded {
        @Named("Types")
        public var types: [String]
        @Named("Socket")
        public var socket: String
        @Named("ProtocolScheme")
        public var protocolScheme: String?

        public init(types: [String], socket: String, protocolScheme: String? = nil) {
            self.types = types
            self.socket = socket
            self.protocolScheme = protocolScheme
        }
    }
}

extension Docker.Engine.Plugin.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        @Named("UID")
        public var uID: Int64?
        @Named("GID")
        public var gID: Int64?

        public init(uID: Int64? = nil, gID: Int64? = nil) {
            self.uID = uID
            self.gID = gID
        }
    }
}

extension Docker.Engine.Plugin.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Network: Hashable, Sendable, JSON.Coded {
        @Named("Type")
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension Docker.Engine.Plugin.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Linux: Hashable, Sendable, JSON.Coded {
        @Named("Capabilities")
        public var capabilities: [String]
        @Named("AllowAllDevices")
        public var allowAllDevices: Bool
        @Named("Devices")
        public var devices: [Docker.Engine.PluginDevice]

        public init(capabilities: [String], allowAllDevices: Bool, devices: [Docker.Engine.PluginDevice]) {
            self.capabilities = capabilities
            self.allowAllDevices = allowAllDevices
            self.devices = devices
        }
    }
}

extension Docker.Engine.Plugin.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Args: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String
        @Named("Description")
        public var description: String
        @Named("Settable")
        public var settable: [String]
        @Named("Value")
        public var value: [String]

        public init(name: String, description: String, settable: [String], value: [String]) {
            self.name = name
            self.description = description
            self.settable = settable
            self.value = value
        }
    }
}

extension Docker.Engine.Plugin.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rootfs: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var diffIds: [String]?

        public init(type: String? = nil, diffIds: [String]? = nil) {
            self.type = type
            self.diffIds = diffIds
        }
    }
}

extension Docker.Engine.Plugin {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        @Named("Mounts")
        public var mounts: [Docker.Engine.PluginMount]
        @Named("Env")
        public var env: [String]
        @Named("Args")
        public var args: [String]
        @Named("Devices")
        public var devices: [Docker.Engine.PluginDevice]

        public init(mounts: [Docker.Engine.PluginMount], env: [String], args: [String], devices: [Docker.Engine.PluginDevice]) {
            self.mounts = mounts
            self.env = env
            self.args = args
            self.devices = devices
        }
    }
}

extension Docker.Engine.Plugin {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        @Named("Description")
        public var description: String
        @Named("Documentation")
        public var documentation: String
        @Named("Interface")
        public var interface: Docker.Engine.Plugin.Config.InterfaceValue
        @Named("Entrypoint")
        public var entrypoint: [String]
        @Named("WorkDir")
        public var workDir: String
        @Named("Network")
        public var network: Docker.Engine.Plugin.Config.Network
        @Named("Linux")
        public var linux: Docker.Engine.Plugin.Config.Linux
        @Named("PropagatedMount")
        public var propagatedMount: String
        @Named("IpcHost")
        public var ipcHost: Bool
        @Named("PidHost")
        public var pidHost: Bool
        @Named("Mounts")
        public var mounts: [Docker.Engine.PluginMount]
        @Named("Env")
        public var env: [Docker.Engine.PluginEnv]
        @Named("Args")
        public var args: Docker.Engine.Plugin.Config.Args
        @Named("User")
        public var user: Docker.Engine.Plugin.Config.User?
        public var rootfs: Docker.Engine.Plugin.Config.Rootfs?

        public init(
            description: String,
            documentation: String,
            interface: Docker.Engine.Plugin.Config.InterfaceValue,
            entrypoint: [String],
            workDir: String,
            network: Docker.Engine.Plugin.Config.Network,
            linux: Docker.Engine.Plugin.Config.Linux,
            propagatedMount: String,
            ipcHost: Bool,
            pidHost: Bool,
            mounts: [Docker.Engine.PluginMount],
            env: [Docker.Engine.PluginEnv],
            args: Docker.Engine.Plugin.Config.Args,
            user: Docker.Engine.Plugin.Config.User? = nil,
            rootfs: Docker.Engine.Plugin.Config.Rootfs? = nil
        ) {
            self.description = description
            self.documentation = documentation
            self.interface = interface
            self.entrypoint = entrypoint
            self.workDir = workDir
            self.network = network
            self.linux = linux
            self.propagatedMount = propagatedMount
            self.ipcHost = ipcHost
            self.pidHost = pidHost
            self.mounts = mounts
            self.env = env
            self.args = args
            self.user = user
            self.rootfs = rootfs
        }
    }
}
