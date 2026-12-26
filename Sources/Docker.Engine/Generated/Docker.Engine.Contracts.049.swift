import Coder_Macros
public import Docker_Engine_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DockerEngineContracts.API.Swarm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Update: Update.Interface, Sendable {
        public protocol Interface {
            func create(_ query: DockerEngineContracts.API.Swarm.Update.Request.CreateQuery, _ request: DockerEngineContracts.API.Swarm.Update.Request.Create) async throws(Docker.Engine.Failure)
        }
    }
}

extension DockerEngineContracts.API.Swarm.Update: HTTP.Interface {}

extension DockerEngineContracts.API.Swarm.Update.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/swarm/update"
        HTTP.Query.form(DockerEngineContracts.API.Swarm.Update.Request.CreateQuery.self)
        HTTP.Body.json(DockerEngineContracts.API.Swarm.Update.Request.Create.self)
    }
}

extension DockerEngineContracts.API.Swarm.Update {
    public enum Request {}
}

extension DockerEngineContracts.API.Swarm.Update.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var version: Int64
        @Named("rotateWorkerToken")
        public var rotateWorkerToken: Bool?
        @Named("rotateManagerToken")
        public var rotateManagerToken: Bool?
        @Named("rotateManagerUnlockKey")
        public var rotateManagerUnlockKey: Bool?

        public init(version: Int64, rotateWorkerToken: Bool? = nil, rotateManagerToken: Bool? = nil, rotateManagerUnlockKey: Bool? = nil) {
            self.version = version
            self.rotateWorkerToken = rotateWorkerToken
            self.rotateManagerToken = rotateManagerToken
            self.rotateManagerUnlockKey = rotateManagerUnlockKey
        }
    }
}

extension DockerEngineContracts.API.Swarm.Update.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("Labels")
        public var labels: [String: String]?
        @Named("Orchestration")
        public var orchestration: DockerEngineContracts.API.Swarm.Update.Request.Create.Orchestration?
        @Named("Raft")
        public var raft: DockerEngineContracts.API.Swarm.Update.Request.Create.Raft?
        @Named("Dispatcher")
        public var dispatcher: DockerEngineContracts.API.Swarm.Update.Request.Create.Dispatcher?
        @Named("CAConfig")
        public var caConfig: DockerEngineContracts.API.Swarm.Update.Request.Create.CAConfig?
        @Named("EncryptionConfig")
        public var encryptionConfig: DockerEngineContracts.API.Swarm.Update.Request.Create.EncryptionConfig?
        @Named("TaskDefaults")
        public var taskDefaults: DockerEngineContracts.API.Swarm.Update.Request.Create.TaskDefaults?

        public init(
            name: String? = nil,
            labels: [String: String]? = nil,
            orchestration: DockerEngineContracts.API.Swarm.Update.Request.Create.Orchestration? = nil,
            raft: DockerEngineContracts.API.Swarm.Update.Request.Create.Raft? = nil,
            dispatcher: DockerEngineContracts.API.Swarm.Update.Request.Create.Dispatcher? = nil,
            caConfig: DockerEngineContracts.API.Swarm.Update.Request.Create.CAConfig? = nil,
            encryptionConfig: DockerEngineContracts.API.Swarm.Update.Request.Create.EncryptionConfig? = nil,
            taskDefaults: DockerEngineContracts.API.Swarm.Update.Request.Create.TaskDefaults? = nil
        ) {
            self.name = name
            self.labels = labels
            self.orchestration = orchestration
            self.raft = raft
            self.dispatcher = dispatcher
            self.caConfig = caConfig
            self.encryptionConfig = encryptionConfig
            self.taskDefaults = taskDefaults
        }
    }
}

extension DockerEngineContracts.API.Swarm.Update.Request.Create.CAConfig.ExternalCAs.ProtocolValue {
    public var description: String { rawValue }
}

extension DockerEngineContracts.API.Swarm.Update.Request.Create.CAConfig.ExternalCAs {
    public enum ProtocolValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cfssl
    }
}

extension DockerEngineContracts.API.Swarm.Update.Request.Create.CAConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalCAs: Hashable, Sendable, JSON.Coded {
        @Named("Protocol")
        @Absent(DockerEngineContracts.API.Swarm.Update.Request.Create.CAConfig.ExternalCAs.ProtocolValue.cfssl)
        public let `protocol`: DockerEngineContracts.API.Swarm.Update.Request.Create.CAConfig.ExternalCAs.ProtocolValue
        @Named("URL")
        public var url: String?
        @Named("Options")
        public var options: [String: String]?
        @Named("CACert")
        public var caCert: String?

        public init(url: String? = nil, options: [String: String]? = nil, caCert: String? = nil) {
            self.url = url
            self.options = options
            self.caCert = caCert
            self.`protocol` = .cfssl
        }

        private init(protocol: DockerEngineContracts.API.Swarm.Update.Request.Create.CAConfig.ExternalCAs.ProtocolValue, url: String?, options: [String: String]?, caCert: String?) {
            self.`protocol` = `protocol`
            self.url = url
            self.options = options
            self.caCert = caCert
        }
    }
}

extension DockerEngineContracts.API.Swarm.Update.Request.Create.TaskDefaults {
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

extension DockerEngineContracts.API.Swarm.Update.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Orchestration: Hashable, Sendable, JSON.Coded {
        @Named("TaskHistoryRetentionLimit")
        public var taskHistoryRetentionLimit: Int64?

        public init(taskHistoryRetentionLimit: Int64? = nil) {
            self.taskHistoryRetentionLimit = taskHistoryRetentionLimit
        }
    }
}

extension DockerEngineContracts.API.Swarm.Update.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Raft: Hashable, Sendable, JSON.Coded {
        @Named("SnapshotInterval")
        public var snapshotInterval: UInt64?
        @Named("KeepOldSnapshots")
        public var keepOldSnapshots: UInt64?
        @Named("LogEntriesForSlowFollowers")
        public var logEntriesForSlowFollowers: UInt64?
        @Named("ElectionTick")
        public var electionTick: Int64?
        @Named("HeartbeatTick")
        public var heartbeatTick: Int64?

        public init(snapshotInterval: UInt64? = nil, keepOldSnapshots: UInt64? = nil, logEntriesForSlowFollowers: UInt64? = nil, electionTick: Int64? = nil, heartbeatTick: Int64? = nil) {
            self.snapshotInterval = snapshotInterval
            self.keepOldSnapshots = keepOldSnapshots
            self.logEntriesForSlowFollowers = logEntriesForSlowFollowers
            self.electionTick = electionTick
            self.heartbeatTick = heartbeatTick
        }
    }
}

extension DockerEngineContracts.API.Swarm.Update.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dispatcher: Hashable, Sendable, JSON.Coded {
        @Named("HeartbeatPeriod")
        public var heartbeatPeriod: Int64?

        public init(heartbeatPeriod: Int64? = nil) {
            self.heartbeatPeriod = heartbeatPeriod
        }
    }
}

extension DockerEngineContracts.API.Swarm.Update.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CAConfig: Hashable, Sendable, JSON.Coded {
        @Named("NodeCertExpiry")
        public var nodeCertExpiry: Int64?
        @Named("ExternalCAs")
        public var externalCas: [DockerEngineContracts.API.Swarm.Update.Request.Create.CAConfig.ExternalCAs]?
        @Named("SigningCACert")
        public var signingCaCert: String?
        @Named("SigningCAKey")
        public var signingCaKey: String?
        @Named("ForceRotate")
        public var forceRotate: UInt64?

        public init(
            nodeCertExpiry: Int64? = nil,
            externalCas: [DockerEngineContracts.API.Swarm.Update.Request.Create.CAConfig.ExternalCAs]? = nil,
            signingCaCert: String? = nil,
            signingCaKey: String? = nil,
            forceRotate: UInt64? = nil
        ) {
            self.nodeCertExpiry = nodeCertExpiry
            self.externalCas = externalCas
            self.signingCaCert = signingCaCert
            self.signingCaKey = signingCaKey
            self.forceRotate = forceRotate
        }
    }
}

extension DockerEngineContracts.API.Swarm.Update.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EncryptionConfig: Hashable, Sendable, JSON.Coded {
        @Named("AutoLockManagers")
        public var autoLockManagers: Bool?

        public init(autoLockManagers: Bool? = nil) {
            self.autoLockManagers = autoLockManagers
        }
    }
}

extension DockerEngineContracts.API.Swarm.Update.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskDefaults: Hashable, Sendable, JSON.Coded {
        @Named("LogDriver")
        public var logDriver: DockerEngineContracts.API.Swarm.Update.Request.Create.TaskDefaults.LogDriver?

        public init(logDriver: DockerEngineContracts.API.Swarm.Update.Request.Create.TaskDefaults.LogDriver? = nil) {
            self.logDriver = logDriver
        }
    }
}
