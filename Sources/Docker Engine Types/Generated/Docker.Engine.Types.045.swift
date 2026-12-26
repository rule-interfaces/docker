import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskSpec: Hashable, Sendable, JSON.Coded {
        @Named("PluginSpec")
        public var pluginSpec: Docker.Engine.TaskSpec.PluginSpec?
        @Named("ContainerSpec")
        public var containerSpec: Docker.Engine.TaskSpec.ContainerSpec?
        @Named("NetworkAttachmentSpec")
        public var networkAttachmentSpec: Docker.Engine.TaskSpec.NetworkAttachmentSpec?
        @Named("Resources")
        public var resources: Docker.Engine.TaskSpec.Resources?
        @Named("RestartPolicy")
        public var restartPolicy: Docker.Engine.TaskSpec.RestartPolicy?
        @Named("Placement")
        public var placement: Docker.Engine.TaskSpec.Placement?
        @Named("ForceUpdate")
        public var forceUpdate: UInt64?
        @Named("Runtime")
        public var runtime: String?
        @Named("Networks")
        public var networks: [Docker.Engine.NetworkAttachmentConfig]?
        @Named("LogDriver")
        public var logDriver: Docker.Engine.TaskSpec.LogDriver?

        public init(
            pluginSpec: Docker.Engine.TaskSpec.PluginSpec? = nil,
            containerSpec: Docker.Engine.TaskSpec.ContainerSpec? = nil,
            networkAttachmentSpec: Docker.Engine.TaskSpec.NetworkAttachmentSpec? = nil,
            resources: Docker.Engine.TaskSpec.Resources? = nil,
            restartPolicy: Docker.Engine.TaskSpec.RestartPolicy? = nil,
            placement: Docker.Engine.TaskSpec.Placement? = nil,
            forceUpdate: UInt64? = nil,
            runtime: String? = nil,
            networks: [Docker.Engine.NetworkAttachmentConfig]? = nil,
            logDriver: Docker.Engine.TaskSpec.LogDriver? = nil
        ) {
            self.pluginSpec = pluginSpec
            self.containerSpec = containerSpec
            self.networkAttachmentSpec = networkAttachmentSpec
            self.resources = resources
            self.restartPolicy = restartPolicy
            self.placement = placement
            self.forceUpdate = forceUpdate
            self.runtime = runtime
            self.networks = networks
            self.logDriver = logDriver
        }
    }
}

extension Docker.Engine.TaskSpec.ContainerSpec.Privileges.Seccomp.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "unconfined": .unconfined
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .unconfined: "unconfined"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension Docker.Engine.TaskSpec.ContainerSpec.Privileges.Seccomp {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case unconfined
        case custom
        case other(String)
    }
}

extension Docker.Engine.TaskSpec.ContainerSpec.Privileges.AppArmor.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Docker.Engine.TaskSpec.ContainerSpec.Privileges.AppArmor {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case disabled
        case other(String)
    }
}

extension Docker.Engine.TaskSpec.ContainerSpec.Privileges {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CredentialSpec: Hashable, Sendable, JSON.Coded {
        @Named("Config")
        public var config: String?
        @Named("File")
        public var file: String?
        @Named("Registry")
        public var registry: String?

        public init(config: String? = nil, file: String? = nil, registry: String? = nil) {
            self.config = config
            self.file = file
            self.registry = registry
        }
    }
}

extension Docker.Engine.TaskSpec.ContainerSpec.Privileges {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SELinuxContext: Hashable, Sendable, JSON.Coded {
        @Named("Disable")
        public var disable: Bool?
        @Named("User")
        public var user: String?
        @Named("Role")
        public var role: String?
        @Named("Type")
        public var type: String?
        @Named("Level")
        public var level: String?

        public init(disable: Bool? = nil, user: String? = nil, role: String? = nil, type: String? = nil, level: String? = nil) {
            self.disable = disable
            self.user = user
            self.role = role
            self.type = type
            self.level = level
        }
    }
}

extension Docker.Engine.TaskSpec.ContainerSpec.Privileges {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Seccomp: Hashable, Sendable, JSON.Coded {
        @Named("Mode")
        public var mode: Docker.Engine.TaskSpec.ContainerSpec.Privileges.Seccomp.Mode?
        @Named("Profile")
        public var profile: String?

        public init(mode: Docker.Engine.TaskSpec.ContainerSpec.Privileges.Seccomp.Mode? = nil, profile: String? = nil) {
            self.mode = mode
            self.profile = profile
        }
    }
}

extension Docker.Engine.TaskSpec.ContainerSpec.Privileges {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppArmor: Hashable, Sendable, JSON.Coded {
        @Named("Mode")
        public var mode: Docker.Engine.TaskSpec.ContainerSpec.Privileges.AppArmor.Mode?

        public init(mode: Docker.Engine.TaskSpec.ContainerSpec.Privileges.AppArmor.Mode? = nil) {
            self.mode = mode
        }
    }
}

extension Docker.Engine.TaskSpec.ContainerSpec.Secrets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct File: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("UID")
        public var uid: String?
        @Named("GID")
        public var gid: String?
        @Named("Mode")
        public var mode: UInt32?

        public init(name: String? = nil, uid: String? = nil, gid: String? = nil, mode: UInt32? = nil) {
            self.name = name
            self.uid = uid
            self.gid = gid
            self.mode = mode
        }
    }
}

extension Docker.Engine.TaskSpec.ContainerSpec.Configs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct File: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("UID")
        public var uid: String?
        @Named("GID")
        public var gid: String?
        @Named("Mode")
        public var mode: UInt32?

        public init(name: String? = nil, uid: String? = nil, gid: String? = nil, mode: UInt32? = nil) {
            self.name = name
            self.uid = uid
            self.gid = gid
            self.mode = mode
        }
    }
}

extension Docker.Engine.TaskSpec.ContainerSpec.Isolation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "process": .process
            case "hyperv": .hyperv
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .process: "process"
        case .hyperv: "hyperv"
        case .other(let value): value
        }
    }
}

extension Docker.Engine.TaskSpec.ContainerSpec {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Privileges: Hashable, Sendable, JSON.Coded {
        @Named("CredentialSpec")
        public var credentialSpec: Docker.Engine.TaskSpec.ContainerSpec.Privileges.CredentialSpec?
        @Named("SELinuxContext")
        public var selinuxContext: Docker.Engine.TaskSpec.ContainerSpec.Privileges.SELinuxContext?
        @Named("Seccomp")
        public var seccomp: Docker.Engine.TaskSpec.ContainerSpec.Privileges.Seccomp?
        @Named("AppArmor")
        public var appArmor: Docker.Engine.TaskSpec.ContainerSpec.Privileges.AppArmor?
        @Named("NoNewPrivileges")
        public var noNewPrivileges: Bool?

        public init(
            credentialSpec: Docker.Engine.TaskSpec.ContainerSpec.Privileges.CredentialSpec? = nil,
            selinuxContext: Docker.Engine.TaskSpec.ContainerSpec.Privileges.SELinuxContext? = nil,
            seccomp: Docker.Engine.TaskSpec.ContainerSpec.Privileges.Seccomp? = nil,
            appArmor: Docker.Engine.TaskSpec.ContainerSpec.Privileges.AppArmor? = nil,
            noNewPrivileges: Bool? = nil
        ) {
            self.credentialSpec = credentialSpec
            self.selinuxContext = selinuxContext
            self.seccomp = seccomp
            self.appArmor = appArmor
            self.noNewPrivileges = noNewPrivileges
        }
    }
}

extension Docker.Engine.TaskSpec.ContainerSpec {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DNSConfig: Hashable, Sendable, JSON.Coded {
        @Named("Nameservers")
        public var nameservers: [String]?
        @Named("Search")
        public var search: [String]?
        @Named("Options")
        public var options: [String]?

        public init(nameservers: [String]? = nil, search: [String]? = nil, options: [String]? = nil) {
            self.nameservers = nameservers
            self.search = search
            self.options = options
        }
    }
}

extension Docker.Engine.TaskSpec.ContainerSpec {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Secrets: Hashable, Sendable, JSON.Coded {
        @Named("File")
        public var file: Docker.Engine.TaskSpec.ContainerSpec.Secrets.File?
        @Named("SecretID")
        public var secretId: String?
        @Named("SecretName")
        public var secretName: String?

        public init(file: Docker.Engine.TaskSpec.ContainerSpec.Secrets.File? = nil, secretId: String? = nil, secretName: String? = nil) {
            self.file = file
            self.secretId = secretId
            self.secretName = secretName
        }
    }
}

extension Docker.Engine.TaskSpec.ContainerSpec {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Configs: Hashable, Sendable, JSON.Coded {
        @Named("File")
        public var file: Docker.Engine.TaskSpec.ContainerSpec.Configs.File?
        @Named("Runtime")
        public var runtime: JSON?
        @Named("ConfigID")
        public var configId: String?
        @Named("ConfigName")
        public var configName: String?

        public init(file: Docker.Engine.TaskSpec.ContainerSpec.Configs.File? = nil, runtime: JSON? = nil, configId: String? = nil, configName: String? = nil) {
            self.file = file
            self.runtime = runtime
            self.configId = configId
            self.configName = configName
        }
    }
}

extension Docker.Engine.TaskSpec.ContainerSpec {
    public enum Isolation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case process
        case hyperv
        case other(String)
    }
}

extension Docker.Engine.TaskSpec.ContainerSpec {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ulimits: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("Soft")
        public var soft: Int64?
        @Named("Hard")
        public var hard: Int64?

        public init(name: String? = nil, soft: Int64? = nil, hard: Int64? = nil) {
            self.name = name
            self.soft = soft
            self.hard = hard
        }
    }
}

extension Docker.Engine.TaskSpec.RestartPolicy.Condition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "on-failure": .onFailure
            case "any": .any
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .onFailure: "on-failure"
        case .any: "any"
        case .other(let value): value
        }
    }
}

extension Docker.Engine.TaskSpec.RestartPolicy {
    public enum Condition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case onFailure
        case any
        case other(String)
    }
}

extension Docker.Engine.TaskSpec.Placement.Preferences {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Spread: Hashable, Sendable, JSON.Coded {
        @Named("SpreadDescriptor")
        public var spreadDescriptor: String?

        public init(spreadDescriptor: String? = nil) {
            self.spreadDescriptor = spreadDescriptor
        }
    }
}

extension Docker.Engine.TaskSpec.Placement {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Preferences: Hashable, Sendable, JSON.Coded {
        @Named("Spread")
        public var spread: Docker.Engine.TaskSpec.Placement.Preferences.Spread?

        public init(spread: Docker.Engine.TaskSpec.Placement.Preferences.Spread? = nil) {
            self.spread = spread
        }
    }
}

extension Docker.Engine.TaskSpec {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PluginSpec: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("Remote")
        public var remote: String?
        @Named("Disabled")
        public var disabled: Bool?
        @Named("PluginPrivilege")
        public var pluginPrivilege: [Docker.Engine.PluginPrivilege]?

        public init(name: String? = nil, remote: String? = nil, disabled: Bool? = nil, pluginPrivilege: [Docker.Engine.PluginPrivilege]? = nil) {
            self.name = name
            self.remote = remote
            self.disabled = disabled
            self.pluginPrivilege = pluginPrivilege
        }
    }
}

extension Docker.Engine.TaskSpec {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerSpec: Hashable, Sendable, JSON.Coded {
        @Named("Image")
        public var image: String?
        @Named("Labels")
        public var labels: [String: String]?
        @Named("Command")
        public var command: [String]?
        @Named("Args")
        public var args: [String]?
        @Named("Hostname")
        public var hostname: String?
        @Named("Env")
        public var env: [String]?
        @Named("Dir")
        public var dir: String?
        @Named("User")
        public var user: String?
        @Named("Groups")
        public var groups: [String]?
        @Named("Privileges")
        public var privileges: Docker.Engine.TaskSpec.ContainerSpec.Privileges?
        @Named("TTY")
        public var tty: Bool?
        @Named("OpenStdin")
        public var openStdin: Bool?
        @Named("ReadOnly")
        public var readOnly: Bool?
        @Named("Mounts")
        public var mounts: [Docker.Engine.Mount]?
        @Named("StopSignal")
        public var stopSignal: String?
        @Named("StopGracePeriod")
        public var stopGracePeriod: Int64?
        @Named("Healthcheck")
        public var healthcheck: Docker.Engine.HealthConfig?
        @Named("Hosts")
        public var hosts: [String]?
        @Named("DNSConfig")
        public var dnsConfig: Docker.Engine.TaskSpec.ContainerSpec.DNSConfig?
        @Named("Secrets")
        public var secrets: [Docker.Engine.TaskSpec.ContainerSpec.Secrets]?
        @Named("OomScoreAdj")
        public var oomScoreAdj: Int64?
        @Named("Configs")
        public var configs: [Docker.Engine.TaskSpec.ContainerSpec.Configs]?
        @Named("Isolation")
        public var isolation: Docker.Engine.TaskSpec.ContainerSpec.Isolation?
        @Named("Init")
        public var `init`: Bool?
        @Named("Sysctls")
        public var sysctls: [String: String]?
        @Named("CapabilityAdd")
        public var capabilityAdd: [String]?
        @Named("CapabilityDrop")
        public var capabilityDrop: [String]?
        @Named("Ulimits")
        public var ulimits: [Docker.Engine.TaskSpec.ContainerSpec.Ulimits]?

        public init(
            image: String? = nil,
            labels: [String: String]? = nil,
            command: [String]? = nil,
            args: [String]? = nil,
            hostname: String? = nil,
            env: [String]? = nil,
            dir: String? = nil,
            user: String? = nil,
            groups: [String]? = nil,
            privileges: Docker.Engine.TaskSpec.ContainerSpec.Privileges? = nil,
            tty: Bool? = nil,
            openStdin: Bool? = nil,
            readOnly: Bool? = nil,
            mounts: [Docker.Engine.Mount]? = nil,
            stopSignal: String? = nil,
            stopGracePeriod: Int64? = nil,
            healthcheck: Docker.Engine.HealthConfig? = nil,
            hosts: [String]? = nil,
            dnsConfig: Docker.Engine.TaskSpec.ContainerSpec.DNSConfig? = nil,
            secrets: [Docker.Engine.TaskSpec.ContainerSpec.Secrets]? = nil,
            oomScoreAdj: Int64? = nil,
            configs: [Docker.Engine.TaskSpec.ContainerSpec.Configs]? = nil,
            isolation: Docker.Engine.TaskSpec.ContainerSpec.Isolation? = nil,
            init: Bool? = nil,
            sysctls: [String: String]? = nil,
            capabilityAdd: [String]? = nil,
            capabilityDrop: [String]? = nil,
            ulimits: [Docker.Engine.TaskSpec.ContainerSpec.Ulimits]? = nil
        ) {
            self.image = image
            self.labels = labels
            self.command = command
            self.args = args
            self.hostname = hostname
            self.env = env
            self.dir = dir
            self.user = user
            self.groups = groups
            self.privileges = privileges
            self.tty = tty
            self.openStdin = openStdin
            self.readOnly = readOnly
            self.mounts = mounts
            self.stopSignal = stopSignal
            self.stopGracePeriod = stopGracePeriod
            self.healthcheck = healthcheck
            self.hosts = hosts
            self.dnsConfig = dnsConfig
            self.secrets = secrets
            self.oomScoreAdj = oomScoreAdj
            self.configs = configs
            self.isolation = isolation
            self.`init` = `init`
            self.sysctls = sysctls
            self.capabilityAdd = capabilityAdd
            self.capabilityDrop = capabilityDrop
            self.ulimits = ulimits
        }
    }
}

extension Docker.Engine.TaskSpec {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkAttachmentSpec: Hashable, Sendable, JSON.Coded {
        @Named("ContainerID")
        public var containerId: String?

        public init(containerId: String? = nil) {
            self.containerId = containerId
        }
    }
}

extension Docker.Engine.TaskSpec {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resources: Hashable, Sendable, JSON.Coded {
        @Named("Limits")
        public var limits: Docker.Engine.Limit?
        @Named("Reservations")
        public var reservations: Docker.Engine.ResourceObject?
        @Named("SwapBytes")
        public var swapBytes: Int64?
        @Named("MemorySwappiness")
        public var memorySwappiness: Int64?

        public init(limits: Docker.Engine.Limit? = nil, reservations: Docker.Engine.ResourceObject? = nil, swapBytes: Int64? = nil, memorySwappiness: Int64? = nil) {
            self.limits = limits
            self.reservations = reservations
            self.swapBytes = swapBytes
            self.memorySwappiness = memorySwappiness
        }
    }
}

extension Docker.Engine.TaskSpec {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestartPolicy: Hashable, Sendable, JSON.Coded {
        @Named("Condition")
        public var condition: Docker.Engine.TaskSpec.RestartPolicy.Condition?
        @Named("Delay")
        public var delay: Int64?
        @Named("MaxAttempts")
        public var maxAttempts: Int64?
        @Named("Window")
        public var window: Int64?

        public init(condition: Docker.Engine.TaskSpec.RestartPolicy.Condition? = nil, delay: Int64? = nil, maxAttempts: Int64? = nil, window: Int64? = nil) {
            self.condition = condition
            self.delay = delay
            self.maxAttempts = maxAttempts
            self.window = window
        }
    }
}

extension Docker.Engine.TaskSpec {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Placement: Hashable, Sendable, JSON.Coded {
        @Named("Constraints")
        public var constraints: [String]?
        @Named("Preferences")
        public var preferences: [Docker.Engine.TaskSpec.Placement.Preferences]?
        @Named("MaxReplicas")
        public var maxReplicas: Int64?
        @Named("Platforms")
        public var platforms: [Docker.Engine.Platform]?

        public init(constraints: [String]? = nil, preferences: [Docker.Engine.TaskSpec.Placement.Preferences]? = nil, maxReplicas: Int64? = nil, platforms: [Docker.Engine.Platform]? = nil) {
            self.constraints = constraints
            self.preferences = preferences
            self.maxReplicas = maxReplicas
            self.platforms = platforms
        }
    }
}

extension Docker.Engine.TaskSpec {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogDriver: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("Options")
        public var options: [String: String]?

        public init(name: String? = nil, options: [String: String]? = nil) {
            self.name = name
            self.options = options
        }
    }
}
