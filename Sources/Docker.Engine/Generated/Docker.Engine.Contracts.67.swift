public import Byte

extension Docker.Engine.Path {
    public struct Containers: Sendable {
        let contract: Docker.Engine.API
        public var json: Docker.Engine.Path.Containers.Json { .init(contract: contract) }
        public var create: Docker.Engine.Path.Containers.Create { .init(contract: contract) }
        public var prune: Docker.Engine.Path.Containers.Prune { .init(contract: contract) }
        public func callAsFunction(_ id: String) -> Docker.Engine.Path.Containers.Item { .init(contract: contract, id: id) }

        public struct Json: Sendable {
            let contract: Docker.Engine.API
            public func list(all: Bool? = nil, limit: Int64? = nil, size: Bool? = nil, filters: String? = nil) async throws(Docker.Engine.Failure) -> [Docker.Engine.ContainerSummary] {
                try await self.contract.containers.json.list(Docker.Engine.API.Containers.Json.Request.ListQuery(all: all, limit: limit, size: size, filters: filters))
            }
        }

        public struct Create: Sendable {
            let contract: Docker.Engine.API
            public func create(
                _ query: Docker.Engine.API.Containers.Create.Request.CreateQuery,
                _ request: Docker.Engine.API.Containers.Create.Request.Create
            ) async throws(Docker.Engine.Failure) -> Docker.Engine.ContainerCreateResponse { try await self.contract.containers.create.create(query, request) }
        }

        public struct Prune: Sendable {
            let contract: Docker.Engine.API
            public func create(filters: String? = nil) async throws(Docker.Engine.Failure) -> Docker.Engine.API.Containers.Prune.Reply.Create {
                try await self.contract.containers.prune.create(Docker.Engine.API.Containers.Prune.Request.CreateQuery(filters: filters))
            }
        }

        public struct Item: Sendable {
            let contract: Docker.Engine.API
            let id: String
            public var json: Docker.Engine.Path.Containers.Item.Json { .init(contract: contract, id: id) }
            public var top: Docker.Engine.Path.Containers.Item.Top { .init(contract: contract, id: id) }
            public var logs: Docker.Engine.Path.Containers.Item.Logs { .init(contract: contract, id: id) }
            public var changes: Docker.Engine.Path.Containers.Item.Changes { .init(contract: contract, id: id) }
            public var export: Docker.Engine.Path.Containers.Item.Export { .init(contract: contract, id: id) }
            public var stats: Docker.Engine.Path.Containers.Item.Stats { .init(contract: contract, id: id) }
            public var attach: Docker.Engine.Path.Containers.Item.Attach { .init(contract: contract, id: id) }
            public var archive: Docker.Engine.Path.Containers.Item.Archive { .init(contract: contract, id: id) }
            public func resize(h: Int64, w: Int64) async throws(Docker.Engine.Failure) {
                try await self.contract.containers.resize(id: self.id, Docker.Engine.API.Containers.Request.ResizeQuery(h: h, w: w))
            }
            public func start(detachKeys: String? = nil) async throws(Docker.Engine.Failure) {
                try await self.contract.containers.start(id: self.id, Docker.Engine.API.Containers.Request.StartQuery(detachKeys: detachKeys))
            }
            public func stop(signal: String? = nil, t: Int64? = nil) async throws(Docker.Engine.Failure) {
                try await self.contract.containers.stop(id: self.id, Docker.Engine.API.Containers.Request.StopQuery(signal: signal, t: t))
            }
            public func restart(signal: String? = nil, t: Int64? = nil) async throws(Docker.Engine.Failure) {
                try await self.contract.containers.restart(id: self.id, Docker.Engine.API.Containers.Request.RestartQuery(signal: signal, t: t))
            }
            public func kill(signal: String? = nil) async throws(Docker.Engine.Failure) {
                try await self.contract.containers.kill(id: self.id, Docker.Engine.API.Containers.Request.KillQuery(signal: signal))
            }
            public func update(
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
            ) async throws(Docker.Engine.Failure) -> Docker.Engine.ContainerUpdateResponse {
                try await self.contract.containers.update(
                    id: self.id,
                    Docker.Engine.API.Containers.Request.Update(
                        cpuShares: cpuShares,
                        memory: memory,
                        cgroupParent: cgroupParent,
                        blkioWeight: blkioWeight,
                        blkioWeightDevice: blkioWeightDevice,
                        blkioDeviceReadBps: blkioDeviceReadBps,
                        blkioDeviceWriteBps: blkioDeviceWriteBps,
                        blkioDeviceReadIOps: blkioDeviceReadIOps,
                        blkioDeviceWriteIOps: blkioDeviceWriteIOps,
                        cpuPeriod: cpuPeriod,
                        cpuQuota: cpuQuota,
                        cpuRealtimePeriod: cpuRealtimePeriod,
                        cpuRealtimeRuntime: cpuRealtimeRuntime,
                        cpusetCpus: cpusetCpus,
                        cpusetMems: cpusetMems,
                        devices: devices,
                        deviceCgroupRules: deviceCgroupRules,
                        deviceRequests: deviceRequests,
                        memoryReservation: memoryReservation,
                        memorySwap: memorySwap,
                        memorySwappiness: memorySwappiness,
                        nanoCpus: nanoCpus,
                        oomKillDisable: oomKillDisable,
                        initial: initial,
                        pidsLimit: pidsLimit,
                        ulimits: ulimits,
                        cpuCount: cpuCount,
                        cpuPercent: cpuPercent,
                        iOMaximumIOps: iOMaximumIOps,
                        iOMaximumBandwidth: iOMaximumBandwidth,
                        restartPolicy: restartPolicy
                    )
                )
            }
            public func rename(name: String) async throws(Docker.Engine.Failure) {
                try await self.contract.containers.rename(id: self.id, Docker.Engine.API.Containers.Request.RenameQuery(name: name))
            }
            public func pause() async throws(Docker.Engine.Failure) { try await self.contract.containers.pause(id: self.id) }
            public func unpause() async throws(Docker.Engine.Failure) { try await self.contract.containers.unpause(id: self.id) }
            public func wait(condition: Docker.Engine.API.Containers.Request.WaitQuery.Condition? = nil) async throws(Docker.Engine.Failure) -> Docker.Engine.ContainerWaitResponse {
                try await self.contract.containers.wait(id: self.id, Docker.Engine.API.Containers.Request.WaitQuery(condition: condition))
            }
            public func delete(v: Bool? = nil, force: Bool? = nil, link: Bool? = nil) async throws(Docker.Engine.Failure) {
                try await self.contract.containers.delete(id: self.id, Docker.Engine.API.Containers.Request.DeleteQuery(v: v, force: force, link: link))
            }
            public func exec(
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
            ) async throws(Docker.Engine.Failure) -> Docker.Engine.IDResponse {
                try await self.contract.containers.exec(
                    id: self.id,
                    Docker.Engine.API.Containers.Request.Exec(
                        attachStdin: attachStdin,
                        attachStdout: attachStdout,
                        attachStderr: attachStderr,
                        consoleSize: consoleSize,
                        detachKeys: detachKeys,
                        tty: tty,
                        env: env,
                        cmd: cmd,
                        privileged: privileged,
                        user: user,
                        workingDir: workingDir
                    )
                )
            }

            public struct Json: Sendable {
                let contract: Docker.Engine.API
                let id: String
                public func get(size: Bool? = nil) async throws(Docker.Engine.Failure) -> Docker.Engine.ContainerInspectResponse {
                    try await self.contract.containers.json.get(id: self.id, Docker.Engine.API.Containers.Json.Request.GetQuery(size: size))
                }
            }

            public struct Top: Sendable {
                let contract: Docker.Engine.API
                let id: String
                public func get(psArgs: String? = nil) async throws(Docker.Engine.Failure) -> Docker.Engine.ContainerTopResponse {
                    try await self.contract.containers.top.get(id: self.id, Docker.Engine.API.Containers.Top.Request.GetQuery(psArgs: psArgs))
                }
            }

            public struct Logs: Sendable {
                let contract: Docker.Engine.API
                let id: String
                public func get(
                    follow: Bool? = nil,
                    stdout: Bool? = nil,
                    stderr: Bool? = nil,
                    since: Int64? = nil,
                    until: Int64? = nil,
                    timestamps: Bool? = nil,
                    tail: String? = nil
                ) async throws(Docker.Engine.Failure) -> [Byte] {
                    try await self.contract.containers.logs.get(
                        id: self.id,
                        Docker.Engine.API.Containers.Logs.Request.GetQuery(follow: follow, stdout: stdout, stderr: stderr, since: since, until: until, timestamps: timestamps, tail: tail)
                    )
                }
            }

            public struct Changes: Sendable {
                let contract: Docker.Engine.API
                let id: String
                public func list() async throws(Docker.Engine.Failure) -> [Docker.Engine.FilesystemChange] { try await self.contract.containers.changes.list(id: self.id) }
            }

            public struct Export: Sendable {
                let contract: Docker.Engine.API
                let id: String
                public func get() async throws(Docker.Engine.Failure) { try await self.contract.containers.export.get(id: self.id) }
            }

            public struct Stats: Sendable {
                let contract: Docker.Engine.API
                let id: String
                public func get(stream: Bool? = nil, oneShot: Bool? = nil) async throws(Docker.Engine.Failure) -> Docker.Engine.ContainerStatsResponse {
                    try await self.contract.containers.stats.get(id: self.id, Docker.Engine.API.Containers.Stats.Request.GetQuery(stream: stream, oneShot: oneShot))
                }
            }

            public struct Attach: Sendable {
                let contract: Docker.Engine.API
                let id: String
                public var ws: Docker.Engine.Path.Containers.Item.Attach.Ws { .init(contract: contract, id: id) }
                public func callAsFunction(
                    detachKeys: String? = nil,
                    logs: Bool? = nil,
                    stream: Bool? = nil,
                    stdin: Bool? = nil,
                    stdout: Bool? = nil,
                    stderr: Bool? = nil
                ) async throws(Docker.Engine.Failure) {
                    try await self.contract.containers.attach(
                        id: self.id,
                        Docker.Engine.API.Containers.Attach.RequestValues.CallAsFunctionQuery(detachKeys: detachKeys, logs: logs, stream: stream, stdin: stdin, stdout: stdout, stderr: stderr)
                    )
                }

                public struct Ws: Sendable {
                    let contract: Docker.Engine.API
                    let id: String
                    public func get(detachKeys: String? = nil, logs: Bool? = nil, stream: Bool? = nil, stdin: Bool? = nil, stdout: Bool? = nil, stderr: Bool? = nil) async throws(Docker.Engine.Failure)
                    {
                        try await self.contract.containers.attach.ws.get(
                            id: self.id,
                            Docker.Engine.API.Containers.Attach.Ws.Request.GetQuery(detachKeys: detachKeys, logs: logs, stream: stream, stdin: stdin, stdout: stdout, stderr: stderr)
                        )
                    }
                }
            }

            public struct Archive: Sendable {
                let contract: Docker.Engine.API
                let id: String
                public func get(path: String) async throws(Docker.Engine.Failure) {
                    try await self.contract.containers.archive.get(id: self.id, Docker.Engine.API.Containers.Archive.Request.GetQuery(path: path))
                }
                public func replace(_ query: Docker.Engine.API.Containers.Archive.Request.ReplaceQuery, _ request: [Byte]) async throws(Docker.Engine.Failure) {
                    try await self.contract.containers.archive.replace(id: self.id, query, request)
                }
                public func head(path: String) async throws(Docker.Engine.Failure) {
                    try await self.contract.containers.archive.head(id: self.id, Docker.Engine.API.Containers.Archive.Request.HeadQuery(path: path))
                }
            }
        }
    }
}
