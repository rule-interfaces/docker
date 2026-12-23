#if Release
    public import Docker
    public import Release_Server

    extension Release.Server.Engine {
        public static func docker(_ docker: Docker.API) -> Self {
            Self(
                network: { input throws(Release.Server.Cause) in
                    do throws(Docker.Failure) { try docker.network(input.name.description) } catch { throw Release.Server.Cause(error.description) }
                },
                start: { input throws(Release.Server.Cause) in
                    let container = input.container
                    do throws(Docker.Failure) {
                        try docker.start(
                            .init(
                                name: container.name.description,
                                image: container.image,
                                network: container.network.description,
                                platform: container.platform,
                                environment: container.environment,
                                port: container.port
                            )
                        )
                    } catch {
                        throw Release.Server.Cause(error.description)
                    }
                },
                execute: { input throws(Release.Server.Cause) in
                    do throws(Docker.Failure) {
                        return try docker.execute(input.arguments, in: input.container.description)
                    } catch {
                        throw Release.Server.Cause(error.description)
                    }
                },
                run: { input throws(Release.Server.Cause) in
                    do throws(Docker.Failure) {
                        return try docker.run(input.program.underlying, input.arguments, in: input.image, platform: input.platform)
                    } catch {
                        throw Release.Server.Cause(error.description)
                    }
                },
                address: { input in
                    docker.address(of: input.container.description, port: input.port)
                },
                state: { input in
                    docker.running(input.container.description) ? .running : .stopped
                },
                log: { input in
                    docker.log(of: input.container.description, lines: input.lines)
                },
                remove: { input in
                    docker.remove(input.containers.map(\.description), network: input.network.description)
                }
            )
        }
    }
#endif
