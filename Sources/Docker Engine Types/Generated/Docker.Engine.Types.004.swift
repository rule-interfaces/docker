import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostConfig: Hashable, Sendable, JSON.Coded {
        @Named("CpuShares")
        public var cpuShares: Int64?
        @Named("Memory")
        public var memory: Int64?
        @Named("CgroupParent")
        public var cgroupParent: String?
        @Named("BlkioWeight")
        public var blkioWeight: Int64?
        @Named("BlkioWeightDevice")
        public var blkioWeightDevice: [Docker.Engine.HostConfig.BlkioWeightDevice]?
        @Named("BlkioDeviceReadBps")
        public var blkioDeviceReadBps: [Docker.Engine.ThrottleDevice]?
        @Named("BlkioDeviceWriteBps")
        public var blkioDeviceWriteBps: [Docker.Engine.ThrottleDevice]?
        @Named("BlkioDeviceReadIOps")
        public var blkioDeviceReadIOps: [Docker.Engine.ThrottleDevice]?
        @Named("BlkioDeviceWriteIOps")
        public var blkioDeviceWriteIOps: [Docker.Engine.ThrottleDevice]?
        @Named("CpuPeriod")
        public var cpuPeriod: Int64?
        @Named("CpuQuota")
        public var cpuQuota: Int64?
        @Named("CpuRealtimePeriod")
        public var cpuRealtimePeriod: Int64?
        @Named("CpuRealtimeRuntime")
        public var cpuRealtimeRuntime: Int64?
        @Named("CpusetCpus")
        public var cpusetCpus: String?
        @Named("CpusetMems")
        public var cpusetMems: String?
        @Named("Devices")
        public var devices: [Docker.Engine.DeviceMapping]?
        @Named("DeviceCgroupRules")
        public var deviceCgroupRules: [String]?
        @Named("DeviceRequests")
        public var deviceRequests: [Docker.Engine.DeviceRequest]?
        @Named("MemoryReservation")
        public var memoryReservation: Int64?
        @Named("MemorySwap")
        public var memorySwap: Int64?
        @Named("MemorySwappiness")
        public var memorySwappiness: Int64?
        @Named("NanoCpus")
        public var nanoCpus: Int64?
        @Named("OomKillDisable")
        public var oomKillDisable: Bool?
        @Named("Init")
        public var `init`: Bool?
        @Named("PidsLimit")
        public var pidsLimit: Int64?
        @Named("Ulimits")
        public var ulimits: [Docker.Engine.HostConfig.Ulimits]?
        @Named("CpuCount")
        public var cpuCount: Int64?
        @Named("CpuPercent")
        public var cpuPercent: Int64?
        @Named("IOMaximumIOps")
        public var ioMaximumIops: Int64?
        @Named("IOMaximumBandwidth")
        public var ioMaximumBandwidth: Int64?
        @Named("Binds")
        public var binds: [String]?
        @Named("ContainerIDFile")
        public var containerIdFile: String?
        @Named("LogConfig")
        public var logConfig: Docker.Engine.HostConfig.LogConfig?
        @Named("NetworkMode")
        public var networkMode: String?
        @Named("PortBindings")
        public var portBindings: [String: [Docker.Engine.PortBinding]]?
        @Named("RestartPolicy")
        public var restartPolicy: Docker.Engine.RestartPolicy?
        @Named("AutoRemove")
        public var autoRemove: Bool?
        @Named("VolumeDriver")
        public var volumeDriver: String?
        @Named("VolumesFrom")
        public var volumesFrom: [String]?
        @Named("Mounts")
        public var mounts: [Docker.Engine.Mount]?
        @Named("ConsoleSize")
        public var consoleSize: [Int64]?
        @Named("Annotations")
        public var annotations: [String: String]?
        @Named("CapAdd")
        public var capAdd: [String]?
        @Named("CapDrop")
        public var capDrop: [String]?
        @Named("CgroupnsMode")
        public var cgroupnsMode: Docker.Engine.HostConfig.CgroupnsMode?
        @Named("Dns")
        public var dns: [String]?
        @Named("DnsOptions")
        public var dnsOptions: [String]?
        @Named("DnsSearch")
        public var dnsSearch: [String]?
        @Named("ExtraHosts")
        public var extraHosts: [String]?
        @Named("GroupAdd")
        public var groupAdd: [String]?
        @Named("IpcMode")
        public var ipcMode: String?
        @Named("Cgroup")
        public var cgroup: String?
        @Named("Links")
        public var links: [String]?
        @Named("OomScoreAdj")
        public var oomScoreAdj: Int64?
        @Named("PidMode")
        public var pidMode: String?
        @Named("Privileged")
        public var privileged: Bool?
        @Named("PublishAllPorts")
        public var publishAllPorts: Bool?
        @Named("ReadonlyRootfs")
        public var readonlyRootfs: Bool?
        @Named("SecurityOpt")
        public var securityOpt: [String]?
        @Named("StorageOpt")
        public var storageOpt: [String: String]?
        @Named("Tmpfs")
        public var tmpfs: [String: String]?
        @Named("UTSMode")
        public var utsMode: String?
        @Named("UsernsMode")
        public var usernsMode: String?
        @Named("ShmSize")
        public var shmSize: Int64?
        @Named("Sysctls")
        public var sysctls: [String: String]?
        @Named("Runtime")
        public var runtime: String?
        @Named("Umask")
        public var umask: UInt32?
        @Named("Isolation")
        public var isolation: Docker.Engine.HostConfig.Isolation?
        @Named("MaskedPaths")
        public var maskedPaths: [String]?
        @Named("ReadonlyPaths")
        public var readonlyPaths: [String]?

        public init(
            cpuShares: Int64? = nil,
            memory: Int64? = nil,
            cgroupParent: String? = nil,
            blkioWeight: Int64? = nil,
            blkioWeightDevice: [Docker.Engine.HostConfig.BlkioWeightDevice]? = nil,
            blkioDeviceReadBps: [Docker.Engine.ThrottleDevice]? = nil,
            blkioDeviceWriteBps: [Docker.Engine.ThrottleDevice]? = nil,
            blkioDeviceReadIOps: [Docker.Engine.ThrottleDevice]? = nil,
            blkioDeviceWriteIOps: [Docker.Engine.ThrottleDevice]? = nil,
            cpuPeriod: Int64? = nil,
            cpuQuota: Int64? = nil,
            cpuRealtimePeriod: Int64? = nil,
            cpuRealtimeRuntime: Int64? = nil,
            cpusetCpus: String? = nil,
            cpusetMems: String? = nil,
            devices: [Docker.Engine.DeviceMapping]? = nil,
            deviceCgroupRules: [String]? = nil,
            deviceRequests: [Docker.Engine.DeviceRequest]? = nil,
            memoryReservation: Int64? = nil,
            memorySwap: Int64? = nil,
            memorySwappiness: Int64? = nil,
            nanoCpus: Int64? = nil,
            oomKillDisable: Bool? = nil,
            init: Bool? = nil,
            pidsLimit: Int64? = nil,
            ulimits: [Docker.Engine.HostConfig.Ulimits]? = nil,
            cpuCount: Int64? = nil,
            cpuPercent: Int64? = nil,
            ioMaximumIops: Int64? = nil,
            ioMaximumBandwidth: Int64? = nil,
            binds: [String]? = nil,
            containerIdFile: String? = nil,
            logConfig: Docker.Engine.HostConfig.LogConfig? = nil,
            networkMode: String? = nil,
            portBindings: [String: [Docker.Engine.PortBinding]]? = nil,
            restartPolicy: Docker.Engine.RestartPolicy? = nil,
            autoRemove: Bool? = nil,
            volumeDriver: String? = nil,
            volumesFrom: [String]? = nil,
            mounts: [Docker.Engine.Mount]? = nil,
            consoleSize: [Int64]? = nil,
            annotations: [String: String]? = nil,
            capAdd: [String]? = nil,
            capDrop: [String]? = nil,
            cgroupnsMode: Docker.Engine.HostConfig.CgroupnsMode? = nil,
            dns: [String]? = nil,
            dnsOptions: [String]? = nil,
            dnsSearch: [String]? = nil,
            extraHosts: [String]? = nil,
            groupAdd: [String]? = nil,
            ipcMode: String? = nil,
            cgroup: String? = nil,
            links: [String]? = nil,
            oomScoreAdj: Int64? = nil,
            pidMode: String? = nil,
            privileged: Bool? = nil,
            publishAllPorts: Bool? = nil,
            readonlyRootfs: Bool? = nil,
            securityOpt: [String]? = nil,
            storageOpt: [String: String]? = nil,
            tmpfs: [String: String]? = nil,
            utsMode: String? = nil,
            usernsMode: String? = nil,
            shmSize: Int64? = nil,
            sysctls: [String: String]? = nil,
            runtime: String? = nil,
            umask: UInt32? = nil,
            isolation: Docker.Engine.HostConfig.Isolation? = nil,
            maskedPaths: [String]? = nil,
            readonlyPaths: [String]? = nil
        ) {
            self.cpuShares = cpuShares
            self.memory = memory
            self.cgroupParent = cgroupParent
            self.blkioWeight = blkioWeight
            self.blkioWeightDevice = blkioWeightDevice
            self.blkioDeviceReadBps = blkioDeviceReadBps
            self.blkioDeviceWriteBps = blkioDeviceWriteBps
            self.blkioDeviceReadIOps = blkioDeviceReadIOps
            self.blkioDeviceWriteIOps = blkioDeviceWriteIOps
            self.cpuPeriod = cpuPeriod
            self.cpuQuota = cpuQuota
            self.cpuRealtimePeriod = cpuRealtimePeriod
            self.cpuRealtimeRuntime = cpuRealtimeRuntime
            self.cpusetCpus = cpusetCpus
            self.cpusetMems = cpusetMems
            self.devices = devices
            self.deviceCgroupRules = deviceCgroupRules
            self.deviceRequests = deviceRequests
            self.memoryReservation = memoryReservation
            self.memorySwap = memorySwap
            self.memorySwappiness = memorySwappiness
            self.nanoCpus = nanoCpus
            self.oomKillDisable = oomKillDisable
            self.`init` = `init`
            self.pidsLimit = pidsLimit
            self.ulimits = ulimits
            self.cpuCount = cpuCount
            self.cpuPercent = cpuPercent
            self.ioMaximumIops = ioMaximumIops
            self.ioMaximumBandwidth = ioMaximumBandwidth
            self.binds = binds
            self.containerIdFile = containerIdFile
            self.logConfig = logConfig
            self.networkMode = networkMode
            self.portBindings = portBindings
            self.restartPolicy = restartPolicy
            self.autoRemove = autoRemove
            self.volumeDriver = volumeDriver
            self.volumesFrom = volumesFrom
            self.mounts = mounts
            self.consoleSize = consoleSize
            self.annotations = annotations
            self.capAdd = capAdd
            self.capDrop = capDrop
            self.cgroupnsMode = cgroupnsMode
            self.dns = dns
            self.dnsOptions = dnsOptions
            self.dnsSearch = dnsSearch
            self.extraHosts = extraHosts
            self.groupAdd = groupAdd
            self.ipcMode = ipcMode
            self.cgroup = cgroup
            self.links = links
            self.oomScoreAdj = oomScoreAdj
            self.pidMode = pidMode
            self.privileged = privileged
            self.publishAllPorts = publishAllPorts
            self.readonlyRootfs = readonlyRootfs
            self.securityOpt = securityOpt
            self.storageOpt = storageOpt
            self.tmpfs = tmpfs
            self.utsMode = utsMode
            self.usernsMode = usernsMode
            self.shmSize = shmSize
            self.sysctls = sysctls
            self.runtime = runtime
            self.umask = umask
            self.isolation = isolation
            self.maskedPaths = maskedPaths
            self.readonlyPaths = readonlyPaths
        }
    }
}

extension Docker.Engine.HostConfig.LogConfig.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "local": .local
            case "json-file": .jsonFile
            case "syslog": .syslog
            case "journald": .journald
            case "gelf": .gelf
            case "fluentd": .fluentd
            case "awslogs": .awslogs
            case "splunk": .splunk
            case "etwlogs": .etwlogs
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .local: "local"
        case .jsonFile: "json-file"
        case .syslog: "syslog"
        case .journald: "journald"
        case .gelf: "gelf"
        case .fluentd: "fluentd"
        case .awslogs: "awslogs"
        case .splunk: "splunk"
        case .etwlogs: "etwlogs"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Docker.Engine.HostConfig.LogConfig {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case local
        case jsonFile
        case syslog
        case journald
        case gelf
        case fluentd
        case awslogs
        case splunk
        case etwlogs
        case none
        case other(String)
    }
}

extension Docker.Engine.HostConfig.CgroupnsMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "private": .`private`
            case "host": .host
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`private`: "private"
        case .host: "host"
        case .other(let value): value
        }
    }
}

extension Docker.Engine.HostConfig.Isolation {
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

extension Docker.Engine.HostConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlkioWeightDevice: Hashable, Sendable, JSON.Coded {
        @Named("Path")
        public var path: String?
        @Named("Weight")
        public var weight: Int64?

        public init(path: String? = nil, weight: Int64? = nil) {
            self.path = path
            self.weight = weight
        }
    }
}

extension Docker.Engine.HostConfig {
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

extension Docker.Engine.HostConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogConfig: Hashable, Sendable, JSON.Coded {
        @Named("Type")
        public var type: Docker.Engine.HostConfig.LogConfig.TypeValue?
        @Named("Config")
        public var config: [String: String]?

        public init(type: Docker.Engine.HostConfig.LogConfig.TypeValue? = nil, config: [String: String]? = nil) {
            self.type = type
            self.config = config
        }
    }
}

extension Docker.Engine.HostConfig {
    public enum CgroupnsMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `private`
        case host
        case other(String)
    }
}

extension Docker.Engine.HostConfig {
    public enum Isolation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case process
        case hyperv
        case other(String)
    }
}
