#if Release
    import Docker
    import Docker_Release
    import Release_Server
    import Synchronization
    import Testing

    @Suite
    struct `Release.Server.Engine.docker Tests` {
        final class Calls: Sendable {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let seen = Mutex<[Swift.String]>([])

            func engine(_ code: Swift.Int32 = 0, saying text: Swift.String = "") -> Release.Server.Engine {
                .docker(
                    .process(
                        Process.Program(
                            running: .init { input throws(Process.Error) in
                                self.seen.withLock { $0.append(input.configuration.arguments.dropFirst().joined(separator: " ")) }
                                return Process.Output(status: .exited(code: code), stdout: Swift.Array(text.utf8), stderr: [])
                            },
                            path: ["/usr/bin"]
                        )
                    )
                )
            }

            var lines: [Swift.String] { seen.withLock { $0 } }
        }

        @Test
        func `the engine's operations are Docker's`() throws {
            let calls = Calls()
            let engine = calls.engine(saying: "true")
            let name = try Release.Server.Engine.Name("database")
            let image = try OCI.Distribution.Reference("postgres:18")
            try engine.network(name)
            try engine.start(.init(name: name, image: image, network: name))
            #expect(try engine.execute(["pg_isready"], in: name) == "true")
            #expect(try engine.run("product", ["terms"], in: image, platform: .init("linux/amd64")) == "true")
            #expect(calls.engine(saying: "127.0.0.1:49153").address(of: name, port: 5432)?.port == 49153)
            #expect(engine.state(of: name) == .running)
            #expect(engine.log(of: name, lines: 5) == "true")
            engine.remove([name], network: name)
            #expect(calls.lines.count == 9)
            #expect(calls.lines.first == "docker network create database")
            #expect(calls.lines.last == "docker network rm database")
        }

        @Test
        func `a refused command is the release's cause`() throws {
            let engine = Calls().engine(1)
            let name = try Release.Server.Engine.Name("database")
            let image = try OCI.Distribution.Reference("postgres:18")
            #expect(throws: Release.Server.Cause("exit status 1")) { try engine.network(name) }
            #expect(throws: Release.Server.Cause("exit status 1")) { try engine.start(.init(name: name, image: image, network: name)) }
            #expect(throws: Release.Server.Cause("exit status 1")) { try engine.execute(["pg_isready"], in: name) }
            #expect(throws: Release.Server.Cause("exit status 1")) { try engine.run("product", [], in: image, platform: .init("linux/amd64")) }
            #expect(engine.state(of: name) == .stopped)
        }
    }
#endif
