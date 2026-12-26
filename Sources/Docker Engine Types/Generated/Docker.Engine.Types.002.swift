public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerInspectResponse: Hashable, Sendable, JSON.Coded {
        @Named("Id")
        public var id: String?
        @Named("Created")
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("Path")
        public var path: String?
        @Named("Args")
        public var args: [String]?
        @Named("State")
        public var state: Docker.Engine.ContainerState?
        @Named("Image")
        public var image: String?
        @Named("ResolvConfPath")
        public var resolvConfPath: String?
        @Named("HostnamePath")
        public var hostnamePath: String?
        @Named("HostsPath")
        public var hostsPath: String?
        @Named("LogPath")
        public var logPath: String?
        @Named("Name")
        public var name: String?
        @Named("RestartCount")
        public var restartCount: Int64?
        @Named("Driver")
        public var driver: String?
        @Named("Platform")
        public var platform: String?
        @Named("ImageManifestDescriptor")
        public var imageManifestDescriptor: Docker.Engine.OCIDescriptor?
        @Named("MountLabel")
        public var mountLabel: String?
        @Named("ProcessLabel")
        public var processLabel: String?
        @Named("AppArmorProfile")
        public var appArmorProfile: String?
        @Named("ExecIDs")
        public var execIds: [String]?
        @Named("HostConfig")
        public var hostConfig: Docker.Engine.HostConfig?
        @Named("GraphDriver")
        public var graphDriver: Docker.Engine.DriverData?
        @Named("Storage")
        public var storage: Docker.Engine.Storage?
        @Named("SizeRw")
        public var sizeRw: Int64?
        @Named("SizeRootFs")
        public var sizeRootFs: Int64?
        @Named("Mounts")
        public var mounts: [Docker.Engine.MountPoint]?
        @Named("Config")
        public var config: Docker.Engine.ContainerConfig?
        @Named("NetworkSettings")
        public var networkSettings: Docker.Engine.NetworkSettings?

        public init(
            id: String? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            path: String? = nil,
            args: [String]? = nil,
            state: Docker.Engine.ContainerState? = nil,
            image: String? = nil,
            resolvConfPath: String? = nil,
            hostnamePath: String? = nil,
            hostsPath: String? = nil,
            logPath: String? = nil,
            name: String? = nil,
            restartCount: Int64? = nil,
            driver: String? = nil,
            platform: String? = nil,
            imageManifestDescriptor: Docker.Engine.OCIDescriptor? = nil,
            mountLabel: String? = nil,
            processLabel: String? = nil,
            appArmorProfile: String? = nil,
            execIds: [String]? = nil,
            hostConfig: Docker.Engine.HostConfig? = nil,
            graphDriver: Docker.Engine.DriverData? = nil,
            storage: Docker.Engine.Storage? = nil,
            sizeRw: Int64? = nil,
            sizeRootFs: Int64? = nil,
            mounts: [Docker.Engine.MountPoint]? = nil,
            config: Docker.Engine.ContainerConfig? = nil,
            networkSettings: Docker.Engine.NetworkSettings? = nil
        ) {
            self.id = id
            self.created = created
            self.path = path
            self.args = args
            self.state = state
            self.image = image
            self.resolvConfPath = resolvConfPath
            self.hostnamePath = hostnamePath
            self.hostsPath = hostsPath
            self.logPath = logPath
            self.name = name
            self.restartCount = restartCount
            self.driver = driver
            self.platform = platform
            self.imageManifestDescriptor = imageManifestDescriptor
            self.mountLabel = mountLabel
            self.processLabel = processLabel
            self.appArmorProfile = appArmorProfile
            self.execIds = execIds
            self.hostConfig = hostConfig
            self.graphDriver = graphDriver
            self.storage = storage
            self.sizeRw = sizeRw
            self.sizeRootFs = sizeRootFs
            self.mounts = mounts
            self.config = config
            self.networkSettings = networkSettings
        }
    }
}
