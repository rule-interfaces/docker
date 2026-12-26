public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Node: Hashable, Sendable, JSON.Coded {
        @Named("ID")
        public var id: String?
        @Named("Version")
        public var version: Docker.Engine.ObjectVersion?
        @Named("CreatedAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("UpdatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("Spec")
        public var spec: Docker.Engine.NodeSpec?
        @Named("Description")
        public var description: Docker.Engine.NodeDescription?
        @Named("Status")
        public var status: Docker.Engine.NodeStatus?
        @Named("ManagerStatus")
        public var managerStatus: Docker.Engine.ManagerStatus?

        public init(
            id: String? = nil,
            version: Docker.Engine.ObjectVersion? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            spec: Docker.Engine.NodeSpec? = nil,
            description: Docker.Engine.NodeDescription? = nil,
            status: Docker.Engine.NodeStatus? = nil,
            managerStatus: Docker.Engine.ManagerStatus? = nil
        ) {
            self.id = id
            self.version = version
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.spec = spec
            self.description = description
            self.status = status
            self.managerStatus = managerStatus
        }
    }
}
