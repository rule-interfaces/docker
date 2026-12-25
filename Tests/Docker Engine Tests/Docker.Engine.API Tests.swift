import Byte
import Docker_Engine
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Interface
import Testing

@Suite
struct `Docker.Engine.API Tests` {
    @Test
    func `a ping is asked for with GET and with HEAD under the version of the description`() throws {
        let get = try Docker.Engine.API.router.request(for: .ping(.get()))
        let head = try Docker.Engine.API.router.request(for: .ping(.head()))

        #expect(get.method == .get)
        #expect(head.method == .head)
        #expect(get.target.reference == "/v1.56/_ping")
        #expect(head.target.reference == "/v1.56/_ping")
    }

    @Test
    func `a network is created by a POST of its name as JSON`() throws {
        let create = Docker.Engine.API.Networks.Create.Request.Create(name: "check")
        let request = try Docker.Engine.API.router.request(for: .networks(.create(.create(create))))

        #expect(request.method == .post)
        #expect(request.target.reference == "/v1.56/networks/create")
        #expect(Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self) == #"{"Name":"check"}"#)
    }

    @Test(.timeLimit(.minutes(1)))
    func `a refusal is the status and the message the daemon answered`() async {
        let docker = Docker.Engine.API(sending: { _ in
            HTTP.Router.Response(status: .notFound, content: #"{"message":"no such container"}"#.utf8.map { Byte(bitPattern: $0) })
        })

        await #expect(throws: Docker.Engine.Failure.refused(.notFound, reason: "no such container")) { _ = try await docker.ping.get() }
    }
}
