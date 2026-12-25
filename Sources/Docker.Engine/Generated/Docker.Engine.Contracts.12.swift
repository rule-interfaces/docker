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
    public struct Containers: Containers.Interface, Sendable {
        public protocol Interface {
            var json: Docker.Engine.API.Containers.Json { get }
            var create: Docker.Engine.API.Containers.Create { get }
            var top: Docker.Engine.API.Containers.Top { get }
            var logs: Docker.Engine.API.Containers.Logs { get }
            var changes: Docker.Engine.API.Containers.Changes { get }
            var export: Docker.Engine.API.Containers.Export { get }
            var stats: Docker.Engine.API.Containers.Stats { get }
            var attach: Docker.Engine.API.Containers.Attach { get }
            var archive: Docker.Engine.API.Containers.Archive { get }
            var prune: Docker.Engine.API.Containers.Prune { get }
            func resize(id: String, _ query: Docker.Engine.API.Containers.Request.ResizeQuery) async throws(Docker.Engine.Failure)
            func start(id: String, _ query: Docker.Engine.API.Containers.Request.StartQuery) async throws(Docker.Engine.Failure)
            func stop(id: String, _ query: Docker.Engine.API.Containers.Request.StopQuery) async throws(Docker.Engine.Failure)
            func restart(id: String, _ query: Docker.Engine.API.Containers.Request.RestartQuery) async throws(Docker.Engine.Failure)
            func kill(id: String, _ query: Docker.Engine.API.Containers.Request.KillQuery) async throws(Docker.Engine.Failure)
            func update(id: String, _ request: Docker.Engine.API.Containers.Request.Update) async throws(Docker.Engine.Failure) -> Docker.Engine.ContainerUpdateResponse
            func rename(id: String, _ query: Docker.Engine.API.Containers.Request.RenameQuery) async throws(Docker.Engine.Failure)
            func pause(id: String) async throws(Docker.Engine.Failure)
            func unpause(id: String) async throws(Docker.Engine.Failure)
            func wait(id: String, _ query: Docker.Engine.API.Containers.Request.WaitQuery) async throws(Docker.Engine.Failure) -> Docker.Engine.ContainerWaitResponse
            func delete(id: String, _ query: Docker.Engine.API.Containers.Request.DeleteQuery) async throws(Docker.Engine.Failure)
            func exec(id: String, _ request: Docker.Engine.API.Containers.Request.Exec) async throws(Docker.Engine.Failure) -> Docker.Engine.IDResponse
        }
    }
}

extension Docker.Engine.API.Containers: HTTP.Interface {}

extension Docker.Engine.API.Containers.Resize: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/containers"
        \.id
        "resize"
        HTTP.Query.form(Docker.Engine.API.Containers.Request.ResizeQuery.self)
    }
}

extension Docker.Engine.API.Containers.Start: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/containers"
        \.id
        "start"
        HTTP.Query.form(Docker.Engine.API.Containers.Request.StartQuery.self)
    }
}

extension Docker.Engine.API.Containers.Stop: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/containers"
        \.id
        "stop"
        HTTP.Query.form(Docker.Engine.API.Containers.Request.StopQuery.self)
    }
}

extension Docker.Engine.API.Containers.Restart: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/containers"
        \.id
        "restart"
        HTTP.Query.form(Docker.Engine.API.Containers.Request.RestartQuery.self)
    }
}

extension Docker.Engine.API.Containers.Kill: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/containers"
        \.id
        "kill"
        HTTP.Query.form(Docker.Engine.API.Containers.Request.KillQuery.self)
    }
}

extension Docker.Engine.API.Containers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/containers"
        \.id
        "update"
        HTTP.Body.json(Docker.Engine.API.Containers.Request.Update.self)
    }
}

extension Docker.Engine.API.Containers.Rename: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/containers"
        \.id
        "rename"
        HTTP.Query.form(Docker.Engine.API.Containers.Request.RenameQuery.self)
    }
}

extension Docker.Engine.API.Containers.Pause: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/containers"
        \.id
        "pause"
    }
}

extension Docker.Engine.API.Containers.Unpause: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/containers"
        \.id
        "unpause"
    }
}

extension Docker.Engine.API.Containers.Wait: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/containers"
        \.id
        "wait"
        HTTP.Query.form(Docker.Engine.API.Containers.Request.WaitQuery.self)
    }
}

extension Docker.Engine.API.Containers.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1.56/containers"
        \.id
        HTTP.Query.form(Docker.Engine.API.Containers.Request.DeleteQuery.self)
    }
}

extension Docker.Engine.API.Containers.Exec: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/containers"
        \.id
        "exec"
        HTTP.Body.json(Docker.Engine.API.Containers.Request.Exec.self)
    }
}

extension Docker.Engine.API.Containers {
    public enum Request {}
}

extension Docker.Engine.API.Containers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ResizeQuery: Hashable, Sendable, Form.Coded {
        public var h: Int64
        public var w: Int64

        public init(h: Int64, w: Int64) {
            self.h = h
            self.w = w
        }
    }
}

extension Docker.Engine.API.Containers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct StartQuery: Hashable, Sendable, Form.Coded {
        @Named("detachKeys")
        public var detachKeys: String?

        public init(detachKeys: String? = nil) {
            self.detachKeys = detachKeys
        }
    }
}

extension Docker.Engine.API.Containers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct StopQuery: Hashable, Sendable, Form.Coded {
        public var signal: String?
        public var t: Int64?

        public init(signal: String? = nil, t: Int64? = nil) {
            self.signal = signal
            self.t = t
        }
    }
}

extension Docker.Engine.API.Containers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RestartQuery: Hashable, Sendable, Form.Coded {
        public var signal: String?
        public var t: Int64?

        public init(signal: String? = nil, t: Int64? = nil) {
            self.signal = signal
            self.t = t
        }
    }
}

extension Docker.Engine.API.Containers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct KillQuery: Hashable, Sendable, Form.Coded {
        public var signal: String?

        public init(signal: String? = nil) {
            self.signal = signal
        }
    }
}

extension Docker.Engine.API.Containers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("CpuShares")
        public var cpuShares: Int64?
        @Named("Memory")
        public var memory: Int64?
        @Named("CgroupParent")
        public var cgroupParent: String?
        @Named("BlkioWeight")
        public var blkioWeight: Int64?
        @Named("BlkioWeightDevice")
        public var blkioWeightDevice: [Docker.Engine.API.Containers.Request.Update.BlkioWeightDevice]?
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
        public var initial: Bool?
        @Named("PidsLimit")
        public var pidsLimit: Int64?
        @Named("Ulimits")
        public var ulimits: [Docker.Engine.API.Containers.Request.Update.Ulimits]?
        @Named("CpuCount")
        public var cpuCount: Int64?
        @Named("CpuPercent")
        public var cpuPercent: Int64?
        @Named("IOMaximumIOps")
        public var iOMaximumIOps: Int64?
        @Named("IOMaximumBandwidth")
        public var iOMaximumBandwidth: Int64?
        @Named("RestartPolicy")
        public var restartPolicy: Docker.Engine.RestartPolicy?

        public init(
            cpuShares: Int64? = nil,
            memory: Int64? = nil,
            cgroupParent: String? = nil,
            blkioWeight: Int64? = nil,
            blkioWeightDevice: [Docker.Engine.API.Containers.Request.Update.BlkioWeightDevice]? = nil,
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
            initial: Bool? = nil,
            pidsLimit: Int64? = nil,
            ulimits: [Docker.Engine.API.Containers.Request.Update.Ulimits]? = nil,
            cpuCount: Int64? = nil,
            cpuPercent: Int64? = nil,
            iOMaximumIOps: Int64? = nil,
            iOMaximumBandwidth: Int64? = nil,
            restartPolicy: Docker.Engine.RestartPolicy? = nil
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
            self.initial = initial
            self.pidsLimit = pidsLimit
            self.ulimits = ulimits
            self.cpuCount = cpuCount
            self.cpuPercent = cpuPercent
            self.iOMaximumIOps = iOMaximumIOps
            self.iOMaximumBandwidth = iOMaximumBandwidth
            self.restartPolicy = restartPolicy
        }
    }
}

extension Docker.Engine.API.Containers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RenameQuery: Hashable, Sendable, Form.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension Docker.Engine.API.Containers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct WaitQuery: Hashable, Sendable, Form.Coded {
        public var condition: Docker.Engine.API.Containers.Request.WaitQuery.Condition?

        public init(condition: Docker.Engine.API.Containers.Request.WaitQuery.Condition? = nil) {
            self.condition = condition
        }
    }
}

extension Docker.Engine.API.Containers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var v: Bool?
        public var force: Bool?
        public var link: Bool?

        public init(v: Bool? = nil, force: Bool? = nil, link: Bool? = nil) {
            self.v = v
            self.force = force
            self.link = link
        }
    }
}

extension Docker.Engine.API.Containers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Exec: Hashable, Sendable, JSON.Coded {
        @Named("AttachStdin")
        public var attachStdin: Bool?
        @Named("AttachStdout")
        public var attachStdout: Bool?
        @Named("AttachStderr")
        public var attachStderr: Bool?
        @Named("ConsoleSize")
        public var consoleSize: [Int64]?
        @Named("DetachKeys")
        public var detachKeys: String?
        @Named("Tty")
        public var tty: Bool?
        @Named("Env")
        public var env: [String]?
        @Named("Cmd")
        public var cmd: [String]?
        @Named("Privileged")
        public var privileged: Bool?
        @Named("User")
        public var user: String?
        @Named("WorkingDir")
        public var workingDir: String?

        public init(
            attachStdin: Bool? = nil,
            attachStdout: Bool? = nil,
            attachStderr: Bool? = nil,
            consoleSize: [Int64]? = nil,
            detachKeys: String? = nil,
            tty: Bool? = nil,
            env: [String]? = nil,
            cmd: [String]? = nil,
            privileged: Bool? = nil,
            user: String? = nil,
            workingDir: String? = nil
        ) {
            self.attachStdin = attachStdin
            self.attachStdout = attachStdout
            self.attachStderr = attachStderr
            self.consoleSize = consoleSize
            self.detachKeys = detachKeys
            self.tty = tty
            self.env = env
            self.cmd = cmd
            self.privileged = privileged
            self.user = user
            self.workingDir = workingDir
        }
    }
}

extension Docker.Engine.API.Containers.Request.Update {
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

extension Docker.Engine.API.Containers.Request.Update {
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

extension Docker.Engine.API.Containers.Request.WaitQuery {
    public enum Condition: String, Hashable, Sendable, Form.Coded {
        case notRunning = "not-running"
        case nextExit = "next-exit"
        case removed
    }
}
