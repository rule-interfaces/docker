import Coder_Macros
public import Docker_Engine_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DockerEngineContracts.API.Exec {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Json: Json.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(Docker.Engine.Failure) -> DockerEngineContracts.API.Exec.Json.Reply.Get
        }
    }
}

extension DockerEngineContracts.API.Exec.Json: HTTP.Interface {}

extension DockerEngineContracts.API.Exec.Json.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1.56/exec"
        \.id
        "json"
    }
}

extension DockerEngineContracts.API.Exec.Json {
    public enum Reply {}
}

extension DockerEngineContracts.API.Exec.Json.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("CanRemove")
        public var canRemove: Bool?
        @Named("DetachKeys")
        public var detachKeys: String?
        @Named("ID")
        public var iD: String?
        @Named("Running")
        public var running: Bool?
        @Named("ExitCode")
        public var exitCode: Int64?
        @Named("ProcessConfig")
        public var processConfig: Docker.Engine.ProcessConfig?
        @Named("OpenStdin")
        public var openStdin: Bool?
        @Named("OpenStderr")
        public var openStderr: Bool?
        @Named("OpenStdout")
        public var openStdout: Bool?
        @Named("ContainerID")
        public var containerID: String?
        @Named("Pid")
        public var pid: Int64?

        public init(
            canRemove: Bool? = nil,
            detachKeys: String? = nil,
            iD: String? = nil,
            running: Bool? = nil,
            exitCode: Int64? = nil,
            processConfig: Docker.Engine.ProcessConfig? = nil,
            openStdin: Bool? = nil,
            openStderr: Bool? = nil,
            openStdout: Bool? = nil,
            containerID: String? = nil,
            pid: Int64? = nil
        ) {
            self.canRemove = canRemove
            self.detachKeys = detachKeys
            self.iD = iD
            self.running = running
            self.exitCode = exitCode
            self.processConfig = processConfig
            self.openStdin = openStdin
            self.openStderr = openStderr
            self.openStdout = openStdout
            self.containerID = containerID
            self.pid = pid
        }
    }
}
