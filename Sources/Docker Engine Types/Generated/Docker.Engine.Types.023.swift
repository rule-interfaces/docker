import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SystemInfo: Hashable, Sendable, JSON.Coded {
        @Named("ID")
        public var id: String?
        @Named("Containers")
        public var containers: Int64?
        @Named("ContainersRunning")
        public var containersRunning: Int64?
        @Named("ContainersPaused")
        public var containersPaused: Int64?
        @Named("ContainersStopped")
        public var containersStopped: Int64?
        @Named("Images")
        public var images: Int64?
        @Named("Driver")
        public var driver: String?
        @Named("DriverStatus")
        public var driverStatus: [[String]]?
        @Named("DockerRootDir")
        public var dockerRootDir: String?
        @Named("Plugins")
        public var plugins: Docker.Engine.PluginsInfo?
        @Named("MemoryLimit")
        public var memoryLimit: Bool?
        @Named("SwapLimit")
        public var swapLimit: Bool?
        @Named("CpuCfsPeriod")
        public var cpuCfsPeriod: Bool?
        @Named("CpuCfsQuota")
        public var cpuCfsQuota: Bool?
        @Named("CPUShares")
        public var cpuShares: Bool?
        @Named("CPUSet")
        public var cpuSet: Bool?
        @Named("PidsLimit")
        public var pidsLimit: Bool?
        @Named("OomKillDisable")
        public var oomKillDisable: Bool?
        @Named("IPv4Forwarding")
        public var ipv4Forwarding: Bool?
        @Named("Debug")
        public var debug: Bool?
        @Named("NFd")
        public var nfd: Int64?
        @Named("NGoroutines")
        public var nGoroutines: Int64?
        @Named("SystemTime")
        public var systemTime: String?
        @Named("LoggingDriver")
        public var loggingDriver: String?
        @Named("CgroupDriver")
        public var cgroupDriver: Docker.Engine.SystemInfo.CgroupDriver?
        @Named("CgroupVersion")
        public var cgroupVersion: Docker.Engine.SystemInfo.CgroupVersion?
        @Named("NEventsListener")
        public var nEventsListener: Int64?
        @Named("KernelVersion")
        public var kernelVersion: String?
        @Named("OperatingSystem")
        public var operatingSystem: String?
        @Named("OSVersion")
        public var osVersion: String?
        @Named("OSType")
        public var osType: String?
        @Named("Architecture")
        public var architecture: String?
        @Named("NCPU")
        public var ncpu: Int64?
        @Named("MemTotal")
        public var memTotal: Int64?
        @Named("IndexServerAddress")
        public var indexServerAddress: String?
        @Named("RegistryConfig")
        public var registryConfig: Docker.Engine.RegistryServiceConfig?
        @Named("GenericResources")
        public var genericResources: [Docker.Engine.SystemInfo.GenericResources]?
        @Named("HttpProxy")
        public var httpProxy: String?
        @Named("HttpsProxy")
        public var httpsProxy: String?
        @Named("NoProxy")
        public var noProxy: String?
        @Named("Name")
        public var name: String?
        @Named("Labels")
        public var labels: [String]?
        @Named("ExperimentalBuild")
        public var experimentalBuild: Bool?
        @Named("ServerVersion")
        public var serverVersion: String?
        @Named("Runtimes")
        public var runtimes: [String: Docker.Engine.Runtime]?
        @Named("DefaultRuntime")
        public var defaultRuntime: String?
        @Named("Swarm")
        public var swarm: Docker.Engine.SwarmInfo?
        @Named("LiveRestoreEnabled")
        public var liveRestoreEnabled: Bool?
        @Named("Isolation")
        public var isolation: Docker.Engine.SystemInfo.Isolation?
        @Named("InitBinary")
        public var initBinary: String?
        @Named("ContainerdCommit")
        public var containerdCommit: Docker.Engine.Commit?
        @Named("RuncCommit")
        public var runcCommit: Docker.Engine.Commit?
        @Named("InitCommit")
        public var initCommit: Docker.Engine.Commit?
        @Named("SecurityOptions")
        public var securityOptions: [String]?
        @Named("ProductLicense")
        public var productLicense: String?
        @Named("DefaultAddressPools")
        public var defaultAddressPools: [Docker.Engine.SystemInfo.DefaultAddressPools]?
        @Named("FirewallBackend")
        public var firewallBackend: Docker.Engine.FirewallInfo?
        @Named("DiscoveredDevices")
        public var discoveredDevices: [Docker.Engine.DeviceInfo]?
        @Named("NRI")
        public var nri: Docker.Engine.NRIInfo?
        @Named("Warnings")
        public var warnings: [String]?
        @Named("CDISpecDirs")
        public var cdiSpecDirs: [String]?
        @Named("Containerd")
        public var containerd: Docker.Engine.ContainerdInfo?

        public init(
            id: String? = nil,
            containers: Int64? = nil,
            containersRunning: Int64? = nil,
            containersPaused: Int64? = nil,
            containersStopped: Int64? = nil,
            images: Int64? = nil,
            driver: String? = nil,
            driverStatus: [[String]]? = nil,
            dockerRootDir: String? = nil,
            plugins: Docker.Engine.PluginsInfo? = nil,
            memoryLimit: Bool? = nil,
            swapLimit: Bool? = nil,
            cpuCfsPeriod: Bool? = nil,
            cpuCfsQuota: Bool? = nil,
            cpuShares: Bool? = nil,
            cpuSet: Bool? = nil,
            pidsLimit: Bool? = nil,
            oomKillDisable: Bool? = nil,
            ipv4Forwarding: Bool? = nil,
            debug: Bool? = nil,
            nfd: Int64? = nil,
            nGoroutines: Int64? = nil,
            systemTime: String? = nil,
            loggingDriver: String? = nil,
            cgroupDriver: Docker.Engine.SystemInfo.CgroupDriver? = nil,
            cgroupVersion: Docker.Engine.SystemInfo.CgroupVersion? = nil,
            nEventsListener: Int64? = nil,
            kernelVersion: String? = nil,
            operatingSystem: String? = nil,
            osVersion: String? = nil,
            osType: String? = nil,
            architecture: String? = nil,
            ncpu: Int64? = nil,
            memTotal: Int64? = nil,
            indexServerAddress: String? = nil,
            registryConfig: Docker.Engine.RegistryServiceConfig? = nil,
            genericResources: [Docker.Engine.SystemInfo.GenericResources]? = nil,
            httpProxy: String? = nil,
            httpsProxy: String? = nil,
            noProxy: String? = nil,
            name: String? = nil,
            labels: [String]? = nil,
            experimentalBuild: Bool? = nil,
            serverVersion: String? = nil,
            runtimes: [String: Docker.Engine.Runtime]? = nil,
            defaultRuntime: String? = nil,
            swarm: Docker.Engine.SwarmInfo? = nil,
            liveRestoreEnabled: Bool? = nil,
            isolation: Docker.Engine.SystemInfo.Isolation? = nil,
            initBinary: String? = nil,
            containerdCommit: Docker.Engine.Commit? = nil,
            runcCommit: Docker.Engine.Commit? = nil,
            initCommit: Docker.Engine.Commit? = nil,
            securityOptions: [String]? = nil,
            productLicense: String? = nil,
            defaultAddressPools: [Docker.Engine.SystemInfo.DefaultAddressPools]? = nil,
            firewallBackend: Docker.Engine.FirewallInfo? = nil,
            discoveredDevices: [Docker.Engine.DeviceInfo]? = nil,
            nri: Docker.Engine.NRIInfo? = nil,
            warnings: [String]? = nil,
            cdiSpecDirs: [String]? = nil,
            containerd: Docker.Engine.ContainerdInfo? = nil
        ) {
            self.id = id
            self.containers = containers
            self.containersRunning = containersRunning
            self.containersPaused = containersPaused
            self.containersStopped = containersStopped
            self.images = images
            self.driver = driver
            self.driverStatus = driverStatus
            self.dockerRootDir = dockerRootDir
            self.plugins = plugins
            self.memoryLimit = memoryLimit
            self.swapLimit = swapLimit
            self.cpuCfsPeriod = cpuCfsPeriod
            self.cpuCfsQuota = cpuCfsQuota
            self.cpuShares = cpuShares
            self.cpuSet = cpuSet
            self.pidsLimit = pidsLimit
            self.oomKillDisable = oomKillDisable
            self.ipv4Forwarding = ipv4Forwarding
            self.debug = debug
            self.nfd = nfd
            self.nGoroutines = nGoroutines
            self.systemTime = systemTime
            self.loggingDriver = loggingDriver
            self.cgroupDriver = cgroupDriver
            self.cgroupVersion = cgroupVersion
            self.nEventsListener = nEventsListener
            self.kernelVersion = kernelVersion
            self.operatingSystem = operatingSystem
            self.osVersion = osVersion
            self.osType = osType
            self.architecture = architecture
            self.ncpu = ncpu
            self.memTotal = memTotal
            self.indexServerAddress = indexServerAddress
            self.registryConfig = registryConfig
            self.genericResources = genericResources
            self.httpProxy = httpProxy
            self.httpsProxy = httpsProxy
            self.noProxy = noProxy
            self.name = name
            self.labels = labels
            self.experimentalBuild = experimentalBuild
            self.serverVersion = serverVersion
            self.runtimes = runtimes
            self.defaultRuntime = defaultRuntime
            self.swarm = swarm
            self.liveRestoreEnabled = liveRestoreEnabled
            self.isolation = isolation
            self.initBinary = initBinary
            self.containerdCommit = containerdCommit
            self.runcCommit = runcCommit
            self.initCommit = initCommit
            self.securityOptions = securityOptions
            self.productLicense = productLicense
            self.defaultAddressPools = defaultAddressPools
            self.firewallBackend = firewallBackend
            self.discoveredDevices = discoveredDevices
            self.nri = nri
            self.warnings = warnings
            self.cdiSpecDirs = cdiSpecDirs
            self.containerd = containerd
        }
    }
}

extension Docker.Engine.SystemInfo.CgroupDriver {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cgroupfs": .cgroupfs
            case "systemd": .systemd
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cgroupfs: "cgroupfs"
        case .systemd: "systemd"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Docker.Engine.SystemInfo.CgroupVersion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "1": ._1
            case "2": ._2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._1: "1"
        case ._2: "2"
        case .other(let value): value
        }
    }
}

extension Docker.Engine.SystemInfo.GenericResources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NamedResourceSpec: Hashable, Sendable, JSON.Coded {
        @Named("Kind")
        public var kind: String?
        @Named("Value")
        public var value: String?

        public init(kind: String? = nil, value: String? = nil) {
            self.kind = kind
            self.value = value
        }
    }
}

extension Docker.Engine.SystemInfo.GenericResources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscreteResourceSpec: Hashable, Sendable, JSON.Coded {
        @Named("Kind")
        public var kind: String?
        @Named("Value")
        public var value: Int64?

        public init(kind: String? = nil, value: Int64? = nil) {
            self.kind = kind
            self.value = value
        }
    }
}

extension Docker.Engine.SystemInfo.Isolation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "hyperv": .hyperv
            case "process": .process
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .hyperv: "hyperv"
        case .process: "process"
        case .other(let value): value
        }
    }
}

extension Docker.Engine.SystemInfo {
    public enum CgroupDriver: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cgroupfs
        case systemd
        case none
        case other(String)
    }
}

extension Docker.Engine.SystemInfo {
    public enum CgroupVersion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1
        case _2
        case other(String)
    }
}

extension Docker.Engine.SystemInfo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenericResources: Hashable, Sendable, JSON.Coded {
        @Named("NamedResourceSpec")
        public var namedResourceSpec: Docker.Engine.SystemInfo.GenericResources.NamedResourceSpec?
        @Named("DiscreteResourceSpec")
        public var discreteResourceSpec: Docker.Engine.SystemInfo.GenericResources.DiscreteResourceSpec?

        public init(
            namedResourceSpec: Docker.Engine.SystemInfo.GenericResources.NamedResourceSpec? = nil,
            discreteResourceSpec: Docker.Engine.SystemInfo.GenericResources.DiscreteResourceSpec? = nil
        ) {
            self.namedResourceSpec = namedResourceSpec
            self.discreteResourceSpec = discreteResourceSpec
        }
    }
}

extension Docker.Engine.SystemInfo {
    public enum Isolation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case hyperv
        case process
        case other(String)
    }
}

extension Docker.Engine.SystemInfo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultAddressPools: Hashable, Sendable, JSON.Coded {
        @Named("Base")
        public var base: String?
        @Named("Size")
        public var size: Int64?

        public init(base: String? = nil, size: Int64? = nil) {
            self.base = base
            self.size = size
        }
    }
}
