#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Docker_Engine
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("DockerEngineContracts.API.Containers.Json.List.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Containers.Json.List.route) }
            Self.record("DockerEngineContracts.API.Containers.Json.Get.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Containers.Json.Get.route) }
            Self.record("DockerEngineContracts.API.Containers.Create.Create.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Containers.Create.Create.route) }
            Self.record("DockerEngineContracts.API.Containers.Top.Get.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Containers.Top.Get.route) }
            Self.record("DockerEngineContracts.API.Containers.Logs.Get.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Containers.Logs.Get.route) }
            Self.record("DockerEngineContracts.API.Containers.Changes.List.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Containers.Changes.List.route) }
            Self.record("DockerEngineContracts.API.Containers.Export.Get.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Containers.Export.Get.route) }
            Self.record("DockerEngineContracts.API.Containers.Stats.Get.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Containers.Stats.Get.route) }
            Self.record("DockerEngineContracts.API.Containers.Attach.Ws.Get.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Containers.Attach.Ws.Get.route) }
            Self.record("DockerEngineContracts.API.Containers.Attach.Run.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Containers.Attach.Run.route) }
            Self.record("DockerEngineContracts.API.Containers.Archive.Get.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Containers.Archive.Get.route) }
            Self.record("DockerEngineContracts.API.Containers.Archive.Replace.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Containers.Archive.Replace.route) }
            Self.record("DockerEngineContracts.API.Containers.Archive.Head.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Containers.Archive.Head.route) }
            Self.record("DockerEngineContracts.API.Containers.Prune.Create.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Containers.Prune.Create.route) }
            Self.record("DockerEngineContracts.API.Containers.Resize.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Containers.Resize.route) }
            Self.record("DockerEngineContracts.API.Containers.Start.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Containers.Start.route) }
            Self.record("DockerEngineContracts.API.Containers.Stop.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Containers.Stop.route) }
            Self.record("DockerEngineContracts.API.Containers.Restart.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Containers.Restart.route) }
            Self.record("DockerEngineContracts.API.Containers.Kill.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Containers.Kill.route) }
            Self.record("DockerEngineContracts.API.Containers.Update.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Containers.Update.route) }
            Self.record("DockerEngineContracts.API.Containers.Rename.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Containers.Rename.route) }
            Self.record("DockerEngineContracts.API.Containers.Pause.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Containers.Pause.route) }
            Self.record("DockerEngineContracts.API.Containers.Unpause.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Containers.Unpause.route) }
            Self.record("DockerEngineContracts.API.Containers.Wait.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Containers.Wait.route) }
            Self.record("DockerEngineContracts.API.Containers.Delete.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Containers.Delete.route) }
            Self.record("DockerEngineContracts.API.Containers.Exec.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Containers.Exec.route) }
            Self.record("DockerEngineContracts.API.Images.Json.List.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Images.Json.List.route) }
            Self.record("DockerEngineContracts.API.Images.Json.Get.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Images.Json.Get.route) }
            Self.record("DockerEngineContracts.API.Images.Create.Create.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Images.Create.Create.route) }
            Self.record("DockerEngineContracts.API.Images.Attestations.List.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Images.Attestations.List.route) }
            Self.record("DockerEngineContracts.API.Images.History.List.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Images.History.List.route) }
            Self.record("DockerEngineContracts.API.Images.Search.List.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Images.Search.List.route) }
            Self.record("DockerEngineContracts.API.Images.Prune.Create.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Images.Prune.Create.route) }
            Self.record("DockerEngineContracts.API.Images.Get.GetName.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Images.Get.GetName.route) }
            Self.record("DockerEngineContracts.API.Images.Get.GetQuery.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Images.Get.GetQuery.route) }
            Self.record("DockerEngineContracts.API.Images.Load.Create.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Images.Load.Create.route) }
            Self.record("DockerEngineContracts.API.Images.Push.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Images.Push.route) }
            Self.record("DockerEngineContracts.API.Images.Tag.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Images.Tag.route) }
            Self.record("DockerEngineContracts.API.Images.Delete.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Images.Delete.route) }
            Self.record("DockerEngineContracts.API.Build.Prune.Create.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Build.Prune.Create.route) }
            Self.record("DockerEngineContracts.API.Build.Create.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Build.Create.route) }
            Self.record("DockerEngineContracts.API.Auth.Create.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Auth.Create.route) }
            Self.record("DockerEngineContracts.API.Info.Get.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Info.Get.route) }
            Self.record("DockerEngineContracts.API.Version.Get.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Version.Get.route) }
            Self.record("DockerEngineContracts.API.Ping.Get.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Ping.Get.route) }
            Self.record("DockerEngineContracts.API.Ping.Head.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Ping.Head.route) }
            Self.record("DockerEngineContracts.API.Commit.Create.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Commit.Create.route) }
            Self.record("DockerEngineContracts.API.Events.Get.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Events.Get.route) }
            Self.record("DockerEngineContracts.API.Events.GetStream.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Events.GetStream.route) }
            Self.record("DockerEngineContracts.API.System.Df.Get.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.System.Df.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("DockerEngineContracts.API.Exec.Json.Get.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Exec.Json.Get.route) }
            Self.record("DockerEngineContracts.API.Exec.Start.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Exec.Start.route) }
            Self.record("DockerEngineContracts.API.Exec.Resize.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Exec.Resize.route) }
            Self.record("DockerEngineContracts.API.Volumes.Create.Create.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Volumes.Create.Create.route) }
            Self.record("DockerEngineContracts.API.Volumes.Prune.Create.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Volumes.Prune.Create.route) }
            Self.record("DockerEngineContracts.API.Volumes.GetQuery.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Volumes.GetQuery.route) }
            Self.record("DockerEngineContracts.API.Volumes.GetName.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Volumes.GetName.route) }
            Self.record("DockerEngineContracts.API.Volumes.Replace.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Volumes.Replace.route) }
            Self.record("DockerEngineContracts.API.Volumes.Delete.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Volumes.Delete.route) }
            Self.record("DockerEngineContracts.API.Networks.Create.Create.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Networks.Create.Create.route) }
            Self.record("DockerEngineContracts.API.Networks.Prune.Create.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Networks.Prune.Create.route) }
            Self.record("DockerEngineContracts.API.Networks.List.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Networks.List.route) }
            Self.record("DockerEngineContracts.API.Networks.Get.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Networks.Get.route) }
            Self.record("DockerEngineContracts.API.Networks.Delete.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Networks.Delete.route) }
            Self.record("DockerEngineContracts.API.Networks.Connect.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Networks.Connect.route) }
            Self.record("DockerEngineContracts.API.Networks.Disconnect.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Networks.Disconnect.route) }
            Self.record("DockerEngineContracts.API.Plugins.Privileges.List.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Plugins.Privileges.List.route) }
            Self.record("DockerEngineContracts.API.Plugins.Pull.Create.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Plugins.Pull.Create.route) }
            Self.record("DockerEngineContracts.API.Plugins.Json.Get.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Plugins.Json.Get.route) }
            Self.record("DockerEngineContracts.API.Plugins.Create.Create.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Plugins.Create.Create.route) }
            Self.record("DockerEngineContracts.API.Plugins.List.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Plugins.List.route) }
            Self.record("DockerEngineContracts.API.Plugins.Delete.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Plugins.Delete.route) }
            Self.record("DockerEngineContracts.API.Plugins.Enable.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Plugins.Enable.route) }
            Self.record("DockerEngineContracts.API.Plugins.Disable.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Plugins.Disable.route) }
            Self.record("DockerEngineContracts.API.Plugins.Upgrade.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Plugins.Upgrade.route) }
            Self.record("DockerEngineContracts.API.Plugins.Push.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Plugins.Push.route) }
            Self.record("DockerEngineContracts.API.Plugins.Set.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Plugins.Set.route) }
            Self.record("DockerEngineContracts.API.Nodes.List.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Nodes.List.route) }
            Self.record("DockerEngineContracts.API.Nodes.Get.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Nodes.Get.route) }
            Self.record("DockerEngineContracts.API.Nodes.Delete.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Nodes.Delete.route) }
            Self.record("DockerEngineContracts.API.Nodes.Update.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Nodes.Update.route) }
            Self.record("DockerEngineContracts.API.Swarm.Init.Create.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Swarm.Init.Create.route) }
            Self.record("DockerEngineContracts.API.Swarm.Join.Create.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Swarm.Join.Create.route) }
            Self.record("DockerEngineContracts.API.Swarm.Leave.Create.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Swarm.Leave.Create.route) }
            Self.record("DockerEngineContracts.API.Swarm.Update.Create.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Swarm.Update.Create.route) }
            Self.record("DockerEngineContracts.API.Swarm.Unlockkey.Get.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Swarm.Unlockkey.Get.route) }
            Self.record("DockerEngineContracts.API.Swarm.Unlock.Create.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Swarm.Unlock.Create.route) }
            Self.record("DockerEngineContracts.API.Swarm.Get.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Swarm.Get.route) }
            Self.record("DockerEngineContracts.API.Services.Create.Create.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Services.Create.Create.route) }
            Self.record("DockerEngineContracts.API.Services.Logs.Get.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Services.Logs.Get.route) }
            Self.record("DockerEngineContracts.API.Services.List.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Services.List.route) }
            Self.record("DockerEngineContracts.API.Services.Get.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Services.Get.route) }
            Self.record("DockerEngineContracts.API.Services.Delete.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Services.Delete.route) }
            Self.record("DockerEngineContracts.API.Services.Update.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Services.Update.route) }
            Self.record("DockerEngineContracts.API.Tasks.Logs.Get.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Tasks.Logs.Get.route) }
            Self.record("DockerEngineContracts.API.Tasks.List.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Tasks.List.route) }
            Self.record("DockerEngineContracts.API.Tasks.Get.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Tasks.Get.route) }
            Self.record("DockerEngineContracts.API.Secrets.Create.Create.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Secrets.Create.Create.route) }
            Self.record("DockerEngineContracts.API.Secrets.List.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Secrets.List.route) }
            Self.record("DockerEngineContracts.API.Secrets.Get.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Secrets.Get.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("DockerEngineContracts.API.Secrets.Delete.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Secrets.Delete.route) }
            Self.record("DockerEngineContracts.API.Secrets.Update.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Secrets.Update.route) }
            Self.record("DockerEngineContracts.API.Configs.Create.Create.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Configs.Create.Create.route) }
            Self.record("DockerEngineContracts.API.Configs.List.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Configs.List.route) }
            Self.record("DockerEngineContracts.API.Configs.Get.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Configs.Get.route) }
            Self.record("DockerEngineContracts.API.Configs.Delete.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Configs.Delete.route) }
            Self.record("DockerEngineContracts.API.Configs.Update.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Configs.Update.route) }
            Self.record("DockerEngineContracts.API.Distribution.Json.Get.route", expected: 3) { Benchmark.consume(DockerEngineContracts.API.Distribution.Json.Get.route) }
            Self.record("DockerEngineContracts.API.Session.Create.route", expected: 2) { Benchmark.consume(DockerEngineContracts.API.Session.Create.route) }
        }
    }
#endif
