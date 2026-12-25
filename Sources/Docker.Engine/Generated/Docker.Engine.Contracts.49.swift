import Coder_Macros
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

extension Docker.Engine.API.Swarm {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Update: Update.Interface, Sendable {
        public protocol Interface {
            func create(_ query: Docker.Engine.API.Swarm.Update.Request.CreateQuery, _ request: Docker.Engine.API.Swarm.Update.Request.Create) async throws(Docker.Engine.Failure)
        }
    }
}

extension Docker.Engine.API.Swarm.Update: HTTP.Interface {}

extension Docker.Engine.API.Swarm.Update.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1.56/swarm/update"
        HTTP.Query.form(Docker.Engine.API.Swarm.Update.Request.CreateQuery.self)
        HTTP.Body.json(Docker.Engine.API.Swarm.Update.Request.Create.self)
    }
}

extension Docker.Engine.API.Swarm.Update {
    public enum Request {}
}

extension Docker.Engine.API.Swarm.Update.Request {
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

extension Docker.Engine.API.Swarm.Update.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("Labels")
        public var labels: [String: String]?
        @Named("Orchestration")
        public var orchestration: Docker.Engine.API.Swarm.Update.Request.Create.Orchestration?
        @Named("Raft")
        public var raft: Docker.Engine.API.Swarm.Update.Request.Create.Raft?
        @Named("Dispatcher")
        public var dispatcher: Docker.Engine.API.Swarm.Update.Request.Create.Dispatcher?
        @Named("CAConfig")
        public var cAConfig: Docker.Engine.API.Swarm.Update.Request.Create.CAConfig?
        @Named("EncryptionConfig")
        public var encryptionConfig: Docker.Engine.API.Swarm.Update.Request.Create.EncryptionConfig?
        @Named("TaskDefaults")
        public var taskDefaults: Docker.Engine.API.Swarm.Update.Request.Create.TaskDefaults?

        public init(
            name: String? = nil,
            labels: [String: String]? = nil,
            orchestration: Docker.Engine.API.Swarm.Update.Request.Create.Orchestration? = nil,
            raft: Docker.Engine.API.Swarm.Update.Request.Create.Raft? = nil,
            dispatcher: Docker.Engine.API.Swarm.Update.Request.Create.Dispatcher? = nil,
            cAConfig: Docker.Engine.API.Swarm.Update.Request.Create.CAConfig? = nil,
            encryptionConfig: Docker.Engine.API.Swarm.Update.Request.Create.EncryptionConfig? = nil,
            taskDefaults: Docker.Engine.API.Swarm.Update.Request.Create.TaskDefaults? = nil
        ) {
            self.name = name
            self.labels = labels
            self.orchestration = orchestration
            self.raft = raft
            self.dispatcher = dispatcher
            self.cAConfig = cAConfig
            self.encryptionConfig = encryptionConfig
            self.taskDefaults = taskDefaults
        }
    }
}

extension Docker.Engine.API.Swarm.Update.Request.Create.CAConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalCAs: Hashable, Sendable, JSON.Coded {
        @Named("Protocol")
        public var `protocol`: String?
        @Named("URL")
        public var uRL: String?
        @Named("Options")
        public var options: [String: String]?
        @Named("CACert")
        public var cACert: String?

        public init(protocol: String? = nil, uRL: String? = nil, options: [String: String]? = nil, cACert: String? = nil) {
            self.`protocol` = `protocol`
            self.uRL = uRL
            self.options = options
            self.cACert = cACert
        }
    }
}

extension Docker.Engine.API.Swarm.Update.Request.Create.TaskDefaults {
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

extension Docker.Engine.API.Swarm.Update.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Orchestration: Hashable, Sendable, JSON.Coded {
        @Named("TaskHistoryRetentionLimit")
        public var taskHistoryRetentionLimit: Int64?

        public init(taskHistoryRetentionLimit: Int64? = nil) {
            self.taskHistoryRetentionLimit = taskHistoryRetentionLimit
        }
    }
}

extension Docker.Engine.API.Swarm.Update.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Raft: Hashable, Sendable, JSON.Coded {
        @Named("SnapshotInterval")
        public var snapshotInterval: Int64?
        @Named("KeepOldSnapshots")
        public var keepOldSnapshots: Int64?
        @Named("LogEntriesForSlowFollowers")
        public var logEntriesForSlowFollowers: Int64?
        @Named("ElectionTick")
        public var electionTick: Int64?
        @Named("HeartbeatTick")
        public var heartbeatTick: Int64?

        public init(snapshotInterval: Int64? = nil, keepOldSnapshots: Int64? = nil, logEntriesForSlowFollowers: Int64? = nil, electionTick: Int64? = nil, heartbeatTick: Int64? = nil) {
            self.snapshotInterval = snapshotInterval
            self.keepOldSnapshots = keepOldSnapshots
            self.logEntriesForSlowFollowers = logEntriesForSlowFollowers
            self.electionTick = electionTick
            self.heartbeatTick = heartbeatTick
        }
    }
}

extension Docker.Engine.API.Swarm.Update.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dispatcher: Hashable, Sendable, JSON.Coded {
        @Named("HeartbeatPeriod")
        public var heartbeatPeriod: Int64?

        public init(heartbeatPeriod: Int64? = nil) {
            self.heartbeatPeriod = heartbeatPeriod
        }
    }
}

extension Docker.Engine.API.Swarm.Update.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CAConfig: Hashable, Sendable, JSON.Coded {
        @Named("NodeCertExpiry")
        public var nodeCertExpiry: Int64?
        @Named("ExternalCAs")
        public var externalCAs: [Docker.Engine.API.Swarm.Update.Request.Create.CAConfig.ExternalCAs]?
        @Named("SigningCACert")
        public var signingCACert: String?
        @Named("SigningCAKey")
        public var signingCAKey: String?
        @Named("ForceRotate")
        public var forceRotate: Int64?

        public init(
            nodeCertExpiry: Int64? = nil,
            externalCAs: [Docker.Engine.API.Swarm.Update.Request.Create.CAConfig.ExternalCAs]? = nil,
            signingCACert: String? = nil,
            signingCAKey: String? = nil,
            forceRotate: Int64? = nil
        ) {
            self.nodeCertExpiry = nodeCertExpiry
            self.externalCAs = externalCAs
            self.signingCACert = signingCACert
            self.signingCAKey = signingCAKey
            self.forceRotate = forceRotate
        }
    }
}

extension Docker.Engine.API.Swarm.Update.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EncryptionConfig: Hashable, Sendable, JSON.Coded {
        @Named("AutoLockManagers")
        public var autoLockManagers: Bool?

        public init(autoLockManagers: Bool? = nil) {
            self.autoLockManagers = autoLockManagers
        }
    }
}

extension Docker.Engine.API.Swarm.Update.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskDefaults: Hashable, Sendable, JSON.Coded {
        @Named("LogDriver")
        public var logDriver: Docker.Engine.API.Swarm.Update.Request.Create.TaskDefaults.LogDriver?

        public init(logDriver: Docker.Engine.API.Swarm.Update.Request.Create.TaskDefaults.LogDriver? = nil) {
            self.logDriver = logDriver
        }
    }
}
